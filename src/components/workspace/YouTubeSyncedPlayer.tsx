'use client';

import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import {
  ArrowLeft,
  BookmarkCheck,
  Check,
  CheckCircle2,
  Clock,
  ExternalLink,
  Film,
  Info,
  Lightbulb,
  Play,
  RotateCcw,
  Scissors,
  Video,
} from 'lucide-react';
import {
  buildDirectEmbedUrl,
  buildDirectWatchUrl,
  decodeVideoPointer,
  encodeVideoPointer,
  formatClipStartMMSS,
  formatSecondsMMSS,
  getClipDurationSeconds,
  getLogicalClipStart,
  parseMMSSInput,
  resolveUnitVideoTracks,
  type ResolvedVideoTrack,
} from '@/lib/engine/videoResolver';
import type { EEAtomicUnit, EEModule, EEUserState, PlaylistMeta } from '@/types/curriculum';

interface YouTubeSyncedPlayerProps {
  unit: EEAtomicUnit;
  moduleData: EEModule | undefined;
  siblingUnits?: EEAtomicUnit[];
  verifiedPlaylists: Record<string, PlaylistMeta>;
  userState: EEUserState;
  shouldResumeSavedPosition: boolean;
  onSyncTimestamp: (videoPointer: string, seconds: number) => void;
  onTimestampChange?: (seconds: number) => void;
  onGoToPractice?: () => void;
}

export function YouTubeSyncedPlayer({
  unit,
  moduleData,
  siblingUnits,
  verifiedPlaylists,
  userState,
  shouldResumeSavedPosition,
  onSyncTimestamp,
  onTimestampChange,
  onGoToPractice,
}: YouTubeSyncedPlayerProps) {
  const tracks = useMemo(
    () => resolveUnitVideoTracks(unit, moduleData, verifiedPlaylists, siblingUnits),
    [unit, moduleData, verifiedPlaylists, siblingUnits]
  );

  const playableTracks = useMemo(
    () => tracks.filter((t) => t.kind !== 'external' && t.segments.length > 0),
    [tracks]
  );
  const externalTracks = useMemo(() => tracks.filter((t) => t.kind === 'external'), [tracks]);

  // Compute initial selection from saved user state — applied ONLY when entering a new unit
  // so 5-second auto-saves NEVER reload the iframe during active playback!
  const computeInitialForUnit = useCallback(() => {
    const isSameUnit = userState.last_atomic_unit_id === unit.id;
    const savedPtr =
      shouldResumeSavedPosition || isSameUnit ? decodeVideoPointer(userState.video_id) : null;
    const savedSeconds =
      shouldResumeSavedPosition && isSameUnit
        ? Math.max(0, Math.floor(userState.video_timestamp_seconds || 0))
        : 0;

    if (savedPtr) {
      const matchedTrackIdx = playableTracks.findIndex(
        (t) => t.source === savedPtr.source || t.playlistId === savedPtr.playlistId
      );
      if (matchedTrackIdx >= 0) {
        const segIdx = playableTracks[matchedTrackIdx].segments.findIndex(
          (s) =>
            (savedPtr.ytVideoId && s.videoId === savedPtr.ytVideoId) ||
            s.playlistIndex === savedPtr.playlistIndex
        );
        return {
          trackIndex: matchedTrackIdx,
          segmentIndex: segIdx >= 0 ? segIdx : 0,
          savedSeconds,
        };
      }
    }
    return {
      trackIndex: 0,
      segmentIndex: 0,
      savedSeconds,
    };
  }, [
    playableTracks,
    shouldResumeSavedPosition,
    unit.id,
    userState.last_atomic_unit_id,
    userState.video_id,
    userState.video_timestamp_seconds,
  ]);

  const initialBoot = useMemo(() => {
    const raw = computeInitialForUnit();
    const bootTrack = playableTracks[raw.trackIndex];
    const bootSeg = bootTrack?.segments[raw.segmentIndex] ?? bootTrack?.segments[0];
    const logicalStart = bootSeg ? getLogicalClipStart(bootSeg.clipStartSeconds) : 0;
    const validSaved =
      bootSeg &&
      raw.savedSeconds >= Math.max(2, logicalStart) &&
      raw.savedSeconds < bootSeg.clipEndSeconds - 10
        ? raw.savedSeconds
        : null;
    return {
      trackIndex: raw.trackIndex,
      segmentIndex: raw.segmentIndex,
      validSaved,
      initialClock: validSaved ?? logicalStart,
    };
  }, [unit.id]); // eslint-disable-line react-hooks/exhaustive-deps

  const [activeTrackIdx, setActiveTrackIdx] = useState<number>(initialBoot.trackIndex);
  const [activeSegmentIdx, setActiveSegmentIdx] = useState<number>(initialBoot.segmentIndex);
  const [isClipMode, setIsClipMode] = useState<boolean>(true);
  const [clipEnded, setClipEnded] = useState<boolean>(false);
  const [replayNonce, setReplayNonce] = useState<number>(0);

  // Explicit launch start seconds for the iframe URL (only updated on unit/track/segment/replay/bookmark/mode actions)
  const [iframeLaunchStart, setIframeLaunchStart] = useState<number | null>(
    initialBoot.validSaved
  );

  // Live playback telemetry state
  const [currentTime, setCurrentTime] = useState<number>(initialBoot.initialClock);
  const [fullDurationSec, setFullDurationSec] = useState<number>(0);
  const [autoSavedSeconds, setAutoSavedSeconds] = useState<number | null>(null);

  // Manual bookmark drawer state
  const [showBookmarkInput, setShowBookmarkInput] = useState<boolean>(false);
  const [bookmarkText, setBookmarkText] = useState<string>(
    initialBoot.validSaved ? formatSecondsMMSS(initialBoot.validSaved) : ''
  );
  const [bookmarkSavedFlash, setBookmarkSavedFlash] = useState<boolean>(false);

  // Refs for real-time postMessage telemetry, fallback timer & hard-stop enforcement
  const iframeRef = useRef<HTMLIFrameElement | null>(null);
  const initializedUnitRef = useRef<string>(unit.id);
  const currentTimeRef = useRef<number>(initialBoot.initialClock);
  const playerStateRef = useRef<number>(-1);
  const lastTelemetryAtRef = useRef<number>(0);
  const lastAutoSavedSecRef = useRef<number>(initialBoot.validSaved ?? 0);

  const activeTrack: ResolvedVideoTrack | undefined = playableTracks[activeTrackIdx];
  const activeSegment = activeTrack?.segments[activeSegmentIdx] ?? activeTrack?.segments[0];

  // Reset player cleanly ONLY when switching to a different unitId
  useEffect(() => {
    if (initializedUnitRef.current === unit.id) return;
    initializedUnitRef.current = unit.id;

    const nextInit = computeInitialForUnit();
    const nextTrack = playableTracks[nextInit.trackIndex];
    const nextSeg = nextTrack?.segments[nextInit.segmentIndex] ?? nextTrack?.segments[0];
    const logicalStart = nextSeg ? getLogicalClipStart(nextSeg.clipStartSeconds) : 0;
    const validSaved =
      nextSeg &&
      nextInit.savedSeconds >= logicalStart &&
      nextInit.savedSeconds < nextSeg.clipEndSeconds - 10
        ? nextInit.savedSeconds
        : null;

    setActiveTrackIdx(nextInit.trackIndex);
    setActiveSegmentIdx(nextInit.segmentIndex);
    setIsClipMode(true);
    setClipEnded(false);
    setReplayNonce(0);
    setIframeLaunchStart(validSaved);
    const startClock = validSaved ?? logicalStart;
    setCurrentTime(startClock);
    currentTimeRef.current = startClock;
    playerStateRef.current = -1;
    lastTelemetryAtRef.current = 0;
    lastAutoSavedSecRef.current = validSaved ?? 0;
    setFullDurationSec(0);
    setAutoSavedSeconds(null);
    setBookmarkText(validSaved ? formatSecondsMMSS(validSaved) : '');
    setShowBookmarkInput(false);
  }, [unit.id, computeInitialForUnit, playableTracks]);

  // Compute safe iframe launch start (always >= 1 in clip mode so YouTube activates &end=)
  const effectiveStartSeconds = useMemo(() => {
    if (!activeSegment) return 1;
    if (iframeLaunchStart !== null && iframeLaunchStart >= 0) {
      if (!isClipMode) return iframeLaunchStart;
      const logicalStart = getLogicalClipStart(activeSegment.clipStartSeconds);
      if (
        iframeLaunchStart >= logicalStart &&
        iframeLaunchStart < activeSegment.clipEndSeconds - 10
      ) {
        return Math.max(1, iframeLaunchStart);
      }
    }
    return isClipMode ? Math.max(1, activeSegment.clipStartSeconds) : 0;
  }, [activeSegment, iframeLaunchStart, isClipMode]);

  // Keep currentTime aligned when switching segment/track/unit before playback starts
  useEffect(() => {
    if (!activeSegment) return;
    const logicalStart =
      iframeLaunchStart !== null && iframeLaunchStart > 1
        ? iframeLaunchStart
        : isClipMode
          ? getLogicalClipStart(activeSegment.clipStartSeconds)
          : 0;
    if (playerStateRef.current === -1) {
      setCurrentTime(logicalStart);
      currentTimeRef.current = logicalStart;
    }
  }, [activeSegment, iframeLaunchStart, isClipMode]);

  const embedSrc = useMemo(() => {
    if (!activeSegment?.videoId) return '';
    if (!isClipMode) {
      return buildDirectEmbedUrl(activeSegment.videoId, effectiveStartSeconds);
    }
    return buildDirectEmbedUrl(
      activeSegment.videoId,
      Math.max(1, effectiveStartSeconds),
      activeSegment.clipEndSeconds
    );
  }, [activeSegment, effectiveStartSeconds, isClipMode]);

  const watchUrl = useMemo(() => {
    if (!activeSegment?.videoId) return activeTrack?.playlistUrl;
    const watchStart = currentTime > 2 ? Math.floor(currentTime) : effectiveStartSeconds;
    return buildDirectWatchUrl(activeSegment.videoId, activeTrack?.playlistId, watchStart);
  }, [
    activeSegment?.videoId,
    activeTrack?.playlistId,
    activeTrack?.playlistUrl,
    currentTime,
    effectiveStartSeconds,
  ]);

  const persistSelection = useCallback(
    (track: ResolvedVideoTrack | undefined, segIdx: number, sec: number) => {
      const seg = track?.segments[segIdx] ?? track?.segments[0];
      if (!track?.playlistId || !seg) return;
      const cleanSec = Math.max(0, Math.floor(sec));
      const pointer = encodeVideoPointer({
        source: track.source,
        playlistId: track.playlistId,
        playlistIndex: seg.playlistIndex,
        ytVideoId: seg.videoId,
      });
      onSyncTimestamp(pointer, cleanSec);
      onTimestampChange?.(cleanSec);
    },
    [onSyncTimestamp, onTimestampChange]
  );

  // Helper: post YouTube iframe command safely
  const postYouTubeMessage = useCallback((payload: Record<string, unknown>) => {
    const win = iframeRef.current?.contentWindow;
    if (!win) return;
    try {
      win.postMessage(JSON.stringify(payload), '*');
    } catch {
      // Cross-origin frame may still be initializing
    }
  }, []);

  const sendListeningHandshake = useCallback(() => {
    postYouTubeMessage({ event: 'listening', id: 1, channel: 'widget' });
  }, [postYouTubeMessage]);

  const sendPauseVideo = useCallback(() => {
    postYouTubeMessage({
      event: 'command',
      func: 'pauseVideo',
      args: [],
      id: 1,
      channel: 'widget',
    });
  }, [postYouTubeMessage]);

  // Hard Stop Enforcer — immediately pauses YouTube and raises ClipEndedOverlay once clipEndSeconds is reached
  const enforceClipHardStop = useCallback(
    (timeSec: number) => {
      if (!isClipMode || !activeSegment) return false;
      if (timeSec >= activeSegment.clipEndSeconds) {
        sendPauseVideo();
        window.setTimeout(sendPauseVideo, 250);
        playerStateRef.current = 2;
        currentTimeRef.current = activeSegment.clipEndSeconds;
        setCurrentTime(activeSegment.clipEndSeconds);
        setClipEnded(true);
        return true;
      }
      return false;
    },
    [isClipMode, activeSegment, sendPauseVideo]
  );

  // 1. Periodic `listening` handshake every 1000ms so YouTube continuously emits `infoDelivery`
  useEffect(() => {
    if (!embedSrc) return;
    const timer = window.setInterval(() => {
      sendListeningHandshake();
    }, 1000);
    return () => window.clearInterval(timer);
  }, [embedSrc, sendListeningHandshake]);

  // 2. Active window postMessage listener for real-time YouTube `infoDelivery` & `onStateChange`
  useEffect(() => {
    if (!activeSegment) return;

    const handleMessage = (event: MessageEvent) => {
      if (
        typeof event.origin === 'string' &&
        !event.origin.includes('youtube.com') &&
        !event.origin.includes('youtube-nocookie.com')
      ) {
        return;
      }

      let data: Record<string, unknown> | null = null;
      if (typeof event.data === 'string') {
        try {
          data = JSON.parse(event.data) as Record<string, unknown>;
        } catch {
          return;
        }
      } else if (event.data && typeof event.data === 'object') {
        data = event.data as Record<string, unknown>;
      }
      if (!data) return;

      const eventName = data.event;

      if (eventName === 'onStateChange' && typeof data.info === 'number') {
        const nextState = data.info;
        playerStateRef.current = nextState;
        if (isClipMode && clipEnded && nextState === 1) {
          // Guard against accidental resume while overlay is visible
          sendPauseVideo();
          return;
        }
        if (
          isClipMode &&
          nextState === 0 &&
          currentTimeRef.current >= activeSegment.clipEndSeconds - 5
        ) {
          currentTimeRef.current = activeSegment.clipEndSeconds;
          setCurrentTime(activeSegment.clipEndSeconds);
          setClipEnded(true);
        }
        return;
      }

      if (
        (eventName === 'infoDelivery' || eventName === 'initialDelivery') &&
        data.info &&
        typeof data.info === 'object'
      ) {
        const info = data.info as Record<string, unknown>;

        if (typeof info.duration === 'number' && info.duration > 30) {
          setFullDurationSec(Math.floor(info.duration));
        }

        if (typeof info.playerState === 'number') {
          playerStateRef.current = info.playerState;
          if (isClipMode && clipEnded && info.playerState === 1) {
            sendPauseVideo();
            return;
          }
          if (
            isClipMode &&
            info.playerState === 0 &&
            currentTimeRef.current >= activeSegment.clipEndSeconds - 5
          ) {
            currentTimeRef.current = activeSegment.clipEndSeconds;
            setCurrentTime(activeSegment.clipEndSeconds);
            setClipEnded(true);
            return;
          }
        }

        if (typeof info.currentTime === 'number' && Number.isFinite(info.currentTime)) {
          lastTelemetryAtRef.current = Date.now();
          const reportedTime = info.currentTime;

          // If overlay is already active in clip mode, keep player paused
          if (isClipMode && clipEnded) {
            if (reportedTime >= activeSegment.clipEndSeconds - 1) {
              sendPauseVideo();
            }
            return;
          }

          // Enforce Hard Stop immediately if reached or scrubbed past clipEndSeconds!
          if (enforceClipHardStop(reportedTime)) {
            return;
          }

          currentTimeRef.current = reportedTime;
          setCurrentTime(reportedTime);
        }
      }
    };

    window.addEventListener('message', handleMessage);
    return () => window.removeEventListener('message', handleMessage);
  }, [activeSegment, isClipMode, clipEnded, enforceClipHardStop, sendPauseVideo]);

  // 3. Fallback local 1-second timer whenever playerState === 1 (in case a browser throttles infoDelivery)
  useEffect(() => {
    if (!activeSegment) return;
    const fallbackTimer = window.setInterval(() => {
      if (playerStateRef.current !== 1 || clipEnded) return;
      const msSinceTelemetry = Date.now() - lastTelemetryAtRef.current;
      if (msSinceTelemetry > 1500) {
        const nextSec = currentTimeRef.current + 1;
        if (enforceClipHardStop(nextSec)) {
          return;
        }
        currentTimeRef.current = nextSec;
        setCurrentTime(nextSec);
      }
    }, 1000);
    return () => window.clearInterval(fallbackTimer);
  }, [activeSegment, clipEnded, enforceClipHardStop]);

  // 4. Automatic timestamp saving every 5 seconds (silent, non-reloading!)
  useEffect(() => {
    if (!activeTrack || !activeSegment) return;
    const saveTimer = window.setInterval(() => {
      const sec = Math.floor(currentTimeRef.current);
      if (sec <= 2) return;
      if (Math.abs(sec - lastAutoSavedSecRef.current) < 2) return;
      lastAutoSavedSecRef.current = sec;
      persistSelection(activeTrack, activeSegmentIdx, sec);
      setAutoSavedSeconds(sec);
    }, 5000);
    return () => window.clearInterval(saveTimer);
  }, [activeTrack, activeSegment, activeSegmentIdx, persistSelection]);

  const handleSelectTrack = (index: number) => {
    if (index === activeTrackIdx) return;
    const nextTrack = playableTracks[index];
    const nextSeg = nextTrack?.segments[0];
    const nextStart = nextSeg ? getLogicalClipStart(nextSeg.clipStartSeconds) : 0;

    setActiveTrackIdx(index);
    setActiveSegmentIdx(0);
    setIsClipMode(true);
    setClipEnded(false);
    setIframeLaunchStart(null);
    setFullDurationSec(0);
    setCurrentTime(nextStart);
    currentTimeRef.current = nextStart;
    playerStateRef.current = -1;
    lastAutoSavedSecRef.current = nextStart;
    setAutoSavedSeconds(null);
    setBookmarkText('');
    persistSelection(nextTrack, 0, nextStart);
  };

  const handleSelectSegment = (segIndex: number) => {
    if (segIndex === activeSegmentIdx) return;
    const nextSeg = activeTrack?.segments[segIndex];
    const nextStart = nextSeg ? getLogicalClipStart(nextSeg.clipStartSeconds) : 0;

    setActiveSegmentIdx(segIndex);
    setIsClipMode(true);
    setClipEnded(false);
    setIframeLaunchStart(null);
    setFullDurationSec(0);
    setCurrentTime(nextStart);
    currentTimeRef.current = nextStart;
    playerStateRef.current = -1;
    lastAutoSavedSecRef.current = nextStart;
    setAutoSavedSeconds(null);
    setBookmarkText('');
    persistSelection(activeTrack, segIndex, nextStart);
  };

  const handleReplayClip = () => {
    if (!activeSegment) return;
    const logicalStart = getLogicalClipStart(activeSegment.clipStartSeconds);
    setClipEnded(false);
    setIsClipMode(true);
    setIframeLaunchStart(Math.max(1, activeSegment.clipStartSeconds));
    setCurrentTime(logicalStart);
    currentTimeRef.current = logicalStart;
    playerStateRef.current = -1;
    setReplayNonce((n) => n + 1);
  };

  const handleContinueFullLectureFromEnd = () => {
    if (!activeSegment) return;
    const resumePoint = Math.floor(activeSegment.clipEndSeconds);
    setClipEnded(false);
    setIsClipMode(false);
    setIframeLaunchStart(resumePoint);
    setCurrentTime(resumePoint);
    currentTimeRef.current = resumePoint;
    playerStateRef.current = -1;
    setReplayNonce((n) => n + 1);
  };

  const handleToggleClipMode = () => {
    if (!activeSegment) return;
    if (isClipMode) {
      // Switching from focused clip -> full lecture from current watched minute
      const continueFrom = Math.max(0, Math.floor(currentTimeRef.current));
      setClipEnded(false);
      setIsClipMode(false);
      setIframeLaunchStart(continueFrom > 1 ? continueFrom : 0);
      playerStateRef.current = -1;
    } else {
      // Returning to focused clip mode
      const logicalStart = getLogicalClipStart(activeSegment.clipStartSeconds);
      setClipEnded(false);
      setIsClipMode(true);
      setIframeLaunchStart(Math.max(1, activeSegment.clipStartSeconds));
      setCurrentTime(logicalStart);
      currentTimeRef.current = logicalStart;
      playerStateRef.current = -1;
    }
  };

  const handleOverlayGoToPractice = () => {
    if (onGoToPractice) {
      onGoToPractice();
      return;
    }
    const target = document.getElementById('lesson-explanation');
    target?.scrollIntoView({ behavior: 'smooth', block: 'start' });
  };

  const handleSaveManualBookmark = (e: React.FormEvent) => {
    e.preventDefault();
    const parsed = parseMMSSInput(bookmarkText);
    if (parsed === null || !activeTrack || !activeSegment) return;
    setIframeLaunchStart(parsed);
    setCurrentTime(parsed);
    currentTimeRef.current = parsed;
    lastAutoSavedSecRef.current = parsed;
    setClipEnded(false);
    if (parsed >= activeSegment.clipEndSeconds - 10) {
      setIsClipMode(false);
    }
    persistSelection(activeTrack, activeSegmentIdx, parsed);
    setAutoSavedSeconds(parsed);
    setBookmarkSavedFlash(true);
    setShowBookmarkInput(false);
    window.setTimeout(() => setBookmarkSavedFlash(false), 2500);
  };

  const handleResumeSavedSeek = () => {
    const saved = Math.max(0, Math.floor(userState.video_timestamp_seconds || 0));
    if (saved > 0) {
      setIframeLaunchStart(saved);
      setCurrentTime(saved);
      currentTimeRef.current = saved;
      setClipEnded(false);
      if (activeSegment && saved >= activeSegment.clipEndSeconds - 10) {
        setIsClipMode(false);
      }
      setReplayNonce((n) => n + 1);
    }
  };

  if (playableTracks.length === 0 && externalTracks.length === 0) {
    return null;
  }

  // Dedicated Clip Progress Bar math
  const clipDisplayStart = activeSegment ? getLogicalClipStart(activeSegment.clipStartSeconds) : 0;
  const clipTotalSeconds = activeSegment
    ? getClipDurationSeconds(activeSegment.clipStartSeconds, activeSegment.clipEndSeconds)
    : 690;
  const elapsedInClipSeconds = Math.min(
    clipTotalSeconds,
    Math.max(0, Math.floor(currentTime - clipDisplayStart))
  );
  const clipPercent = Math.min(
    100,
    Math.max(0, Math.round((elapsedInClipSeconds / clipTotalSeconds) * 100))
  );
  const fullLectureMinutesEstimate =
    fullDurationSec >= 60 ? Math.round(fullDurationSec / 60) : 48;

  return (
    <div className="rounded-2xl border border-slate-200 bg-white overflow-hidden shadow-sm">
      {/* Top Source Switcher & Direct YouTube Link */}
      <div className="p-4 border-b border-slate-200 bg-[#F8FAFC] flex flex-wrap items-center justify-between gap-3">
        {/* Clearly Labeled Primary vs Optional Source Buttons */}
        <div className="flex flex-wrap items-center gap-2">
          {playableTracks.map((track, idx) => {
            const isSelected = idx === activeTrackIdx;
            const optionalLabel =
              track.kind === 'recitation' ? 'רשות / תרגול' : 'רשות / זווית נוספת';

            return (
              <button
                key={track.id}
                type="button"
                onClick={() => handleSelectTrack(idx)}
                className={`inline-flex items-center gap-2 px-3.5 py-2 rounded-xl text-xs font-bold transition-colors cursor-pointer ${
                  isSelected
                    ? 'bg-blue-700 text-white shadow-xs'
                    : 'bg-white border border-slate-200 text-slate-700 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200'
                }`}
              >
                {track.isPrimary ? (
                  <>
                    <Video className="w-4 h-4 shrink-0" />
                    <span>
                      קטע עיקרי ({track.clipDurationMinutes} דק׳) · {track.instructor}
                    </span>
                  </>
                ) : (
                  <>
                    <Lightbulb className="w-4 h-4 shrink-0" />
                    <span>
                      {optionalLabel} · {track.instructor}
                    </span>
                  </>
                )}
              </button>
            );
          })}
        </div>

        {/* Auto-Save Status + Bookmark + Direct Watch in YouTube Button */}
        <div className="flex flex-wrap items-center gap-2 text-xs">
          {activeSegment && (
            <button
              type="button"
              onClick={() => {
                setBookmarkText(formatSecondsMMSS(Math.floor(currentTime)));
                setShowBookmarkInput((v) => !v);
              }}
              title="דקת הצפייה נשמרת אוטומטית כל 5 שניות — ואפשר גם להזין דקה ידנית"
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-white border border-slate-200 text-slate-700 hover:bg-slate-100 font-semibold transition-colors cursor-pointer"
            >
              {bookmarkSavedFlash ? (
                <>
                  <Check className="w-3.5 h-3.5 text-emerald-700" />
                  <span className="text-emerald-800">
                    נשמר ({formatSecondsMMSS(Math.floor(currentTime))})
                  </span>
                </>
              ) : autoSavedSeconds !== null && autoSavedSeconds > 2 ? (
                <>
                  <BookmarkCheck className="w-3.5 h-3.5 text-emerald-700" />
                  <span className="text-emerald-800">
                    נשמר אוטומטית ({formatSecondsMMSS(autoSavedSeconds)})
                  </span>
                </>
              ) : (
                <>
                  <BookmarkCheck className="w-3.5 h-3.5 text-emerald-700" />
                  <span>
                    {iframeLaunchStart !== null && iframeLaunchStart > 1
                      ? `עצרת ב-${formatSecondsMMSS(iframeLaunchStart)}`
                      : 'שמור דקת צפייה'}
                  </span>
                </>
              )}
            </button>
          )}

          {userState.last_atomic_unit_id === unit.id &&
            userState.video_timestamp_seconds > 5 &&
            Math.abs(Math.floor(currentTime) - userState.video_timestamp_seconds) > 10 && (
              <button
                type="button"
                onClick={handleResumeSavedSeek}
                className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-amber-50 border border-amber-200 text-amber-900 hover:bg-amber-100/70 font-semibold transition-colors cursor-pointer"
              >
                <RotateCcw className="w-3.5 h-3.5" />
                <span>המשך מ-{formatSecondsMMSS(userState.video_timestamp_seconds)}</span>
              </button>
            )}

          {watchUrl && (
            <a
              href={watchUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-blue-50 hover:bg-blue-100 text-blue-800 border border-blue-200 font-bold transition-colors"
            >
              <span>פתח סרטון ב-YouTube בחלון חדש</span>
              <ExternalLink className="w-3.5 h-3.5" />
            </a>
          )}
        </div>
      </div>

      {/* Clear Student Guidance Banner: How to Watch Without Overwhelm */}
      {activeTrack && activeSegment && (
        <div className="px-4 py-2.5 bg-amber-50/70 border-b border-amber-200/80 text-xs text-slate-700 leading-relaxed flex items-start gap-2">
          <Lightbulb className="w-4 h-4 text-amber-700 shrink-0 mt-0.5" />
          {playableTracks.length >= 2 ? (
            <p>
              <strong className="text-slate-900">איך לצפות?</strong> אין צורך לצפות בשני הסרטונים
              בשלמותם! הנגן חתוך אוטומטית רק ל-
              <strong className="text-blue-900">
                דקות {formatClipStartMMSS(activeSegment.clipStartSeconds)}–
                {formatSecondsMMSS(activeSegment.clipEndSeconds)} (
                {activeSegment.clipDurationMinutes} דק׳ בלבד)
              </strong>{' '}
              הרלוונטיות לשיעור זה ויעצור שם אוטומטית. המקור השני הוא{' '}
              <strong className="text-slate-900">רשות</strong> למי שרוצה הסבר נוסף או תרגול.
            </p>
          ) : (
            <p>
              <strong className="text-slate-900">צפייה ממוקדת:</strong> אין צורך לצפות בהרצאה שלמה —
              הנגן חתוך אוטומטית רק ל-
              <strong className="text-blue-900">
                דקות {formatClipStartMMSS(activeSegment.clipStartSeconds)}–
                {formatSecondsMMSS(activeSegment.clipEndSeconds)} (
                {activeSegment.clipDurationMinutes} דק׳ בלבד)
              </strong>{' '}
              הרלוונטיות לשיעור זה ויעצור שם אוטומטית.
            </p>
          )}
        </div>
      )}

      {/* Optional compact manual bookmark bar */}
      {showBookmarkInput && (
        <form
          onSubmit={handleSaveManualBookmark}
          className="px-4 py-2.5 bg-blue-50/70 border-b border-blue-200 flex flex-wrap items-center gap-2 text-xs"
        >
          <Clock className="w-4 h-4 text-blue-700 shrink-0" />
          <label htmlFor="yt-bookmark-input" className="font-semibold text-slate-800">
            באיזו דקה עצרת? (למשל 08:30):
          </label>
          <input
            id="yt-bookmark-input"
            type="text"
            dir="ltr"
            value={bookmarkText}
            onChange={(e) => setBookmarkText(e.target.value)}
            placeholder="08:30"
            className="w-24 px-2.5 py-1 rounded-lg border border-slate-300 bg-white text-slate-900 font-mono text-xs focus:outline-none focus:ring-2 focus:ring-blue-600/30"
          />
          <button
            type="submit"
            className="px-3 py-1 rounded-lg bg-blue-700 hover:bg-blue-800 text-white font-bold cursor-pointer"
          >
            שמור מיקום
          </button>
          <button
            type="button"
            onClick={() => setShowBookmarkInput(false)}
            className="px-2 py-1 text-slate-600 hover:text-slate-900 cursor-pointer"
          >
            ביטול
          </button>
        </form>
      )}

      {/* Direct Single-Video YouTube Embed + Active Hard-Stop ClipEndedOverlay */}
      {activeTrack && activeSegment && embedSrc && (
        <>
          <div className="relative aspect-video w-full bg-slate-900">
            {!(clipEnded && isClipMode) && (
              <iframe
                ref={iframeRef}
                key={`${activeSegment.videoId}-${effectiveStartSeconds}-${isClipMode ? activeSegment.clipEndSeconds : 'full'}-${replayNonce}`}
                src={embedSrc}
                title={`${activeTrack.instructor} — ${activeSegment.label}`}
                onLoad={sendListeningHandshake}
                className="w-full h-full border-0"
                referrerPolicy="strict-origin-when-cross-origin"
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                allowFullScreen
              />
            )}

            {/* Hard-Stop ClipEndedOverlay — covers irrelevant lecture continuation */}
            {clipEnded && isClipMode && (
              <div
                role="dialog"
                aria-label="סיום קטע הווידאו של השיעור"
                className="absolute inset-0 z-20 flex items-center justify-center bg-slate-900/95 backdrop-blur-sm p-4 sm:p-6 overflow-y-auto"
              >
                <div className="w-full max-w-xl rounded-2xl border border-slate-200 bg-white p-5 sm:p-7 shadow-xl text-center space-y-4">
                  <div className="inline-flex items-center justify-center w-12 h-12 rounded-full bg-emerald-50 border border-emerald-200 text-emerald-700 mx-auto">
                    <CheckCircle2 className="w-7 h-7" />
                  </div>

                  <div className="space-y-2">
                    <h3 className="text-base sm:text-lg font-extrabold text-slate-900 leading-snug">
                      ✅ סיימת את קטע הווידאו של השיעור הזה! (
                      {formatClipStartMMSS(activeSegment.clipStartSeconds)}–
                      {formatSecondsMMSS(activeSegment.clipEndSeconds)})
                    </h3>
                    <p className="text-xs sm:text-sm text-slate-600 leading-relaxed">
                      מנקודה זו ואילך בסרטון המרצה עובר לנושאים מתקדמים יותר שאינם חלק מהשיעור
                      הנוכחי. מומלץ כעת לקרוא את ההסבר ומילון הסימנים למטה או לעבור לתרגול העצמי.
                    </p>
                  </div>

                  <div className="flex flex-col sm:flex-row items-center justify-center gap-2.5 pt-1">
                    <button
                      type="button"
                      onClick={handleOverlayGoToPractice}
                      className="w-full sm:w-auto inline-flex items-center justify-center gap-2 px-5 py-2.5 rounded-xl text-xs sm:text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-sm transition-colors cursor-pointer"
                    >
                      <span>למעבר לתרגול העצמי</span>
                      <ArrowLeft className="w-4 h-4" />
                    </button>

                    <button
                      type="button"
                      onClick={handleReplayClip}
                      className="w-full sm:w-auto inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 hover:bg-slate-200/80 text-slate-800 border border-slate-200 transition-colors cursor-pointer"
                    >
                      <RotateCcw className="w-4 h-4" />
                      <span>צפה שוב בקטע זה מההתחלה</span>
                    </button>
                  </div>

                  <div className="pt-1">
                    <button
                      type="button"
                      onClick={handleContinueFullLectureFromEnd}
                      className="text-xs text-slate-500 hover:text-blue-700 underline underline-offset-2 transition-colors cursor-pointer"
                    >
                      המשך לצפות בהרצאה המלאה בכל זאת
                    </button>
                  </div>
                </div>
              </div>
            )}
          </div>

          {/* Dedicated Lesson Clip Progress Bar (immediately under video) */}
          <div className="px-4 py-3.5 bg-white border-t border-slate-200 space-y-2">
            {isClipMode ? (
              <>
                <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                  <div className="flex items-center gap-2 font-bold text-slate-800">
                    <Clock className="w-3.5 h-3.5 text-blue-700 shrink-0" />
                    <span>
                      <span dir="ltr" className="font-mono text-blue-800">
                        {formatSecondsMMSS(elapsedInClipSeconds)}
                      </span>{' '}
                      מתוך{' '}
                      <span dir="ltr" className="font-mono text-slate-900">
                        {formatSecondsMMSS(clipTotalSeconds)}
                      </span>{' '}
                      דק׳ של קטע השיעור ({clipPercent}%)
                    </span>
                    {clipDisplayStart > 0 && (
                      <span className="text-[11px] font-normal text-slate-500">
                        (דקה{' '}
                        <span dir="ltr" className="font-mono">
                          {formatSecondsMMSS(Math.max(clipDisplayStart, Math.floor(currentTime)))}
                        </span>{' '}
                        בסרטון)
                      </span>
                    )}
                  </div>
                  <span className="text-[11px] font-semibold text-emerald-700">
                    {clipEnded ? 'הושלם ✓' : 'עצירה אוטומטית פעילה ✓'}
                  </span>
                </div>

                {/* Progress Track */}
                <div
                  role="progressbar"
                  aria-valuenow={clipPercent}
                  aria-valuemin={0}
                  aria-valuemax={100}
                  aria-label="התקדמות בקטע השיעור"
                  className="w-full h-2.5 rounded-full bg-slate-100 border border-slate-200/80 overflow-hidden"
                >
                  <div
                    className={`h-full rounded-full transition-all duration-300 ${
                      clipEnded || clipPercent >= 100 ? 'bg-emerald-600' : 'bg-blue-600'
                    }`}
                    style={{ width: `${clipPercent}%` }}
                  />
                </div>

                <p className="text-[11px] text-slate-500 leading-relaxed">
                  (הערה: הפס האדום בתוך יוטיוב מציג את אורך ההרצאה המלאה של{' '}
                  {fullLectureMinutesEstimate} דק׳, אך השיעור שלך מסתיים בדקה{' '}
                  <strong className="text-slate-700 font-mono" dir="ltr">
                    {formatSecondsMMSS(activeSegment.clipEndSeconds)}
                  </strong>{' '}
                  והנגן יעצור שם אוטומטית)
                </p>
              </>
            ) : (
              <div className="flex flex-wrap items-center justify-between gap-2 text-xs text-slate-600">
                <span className="inline-flex items-center gap-1.5">
                  <Film className="w-3.5 h-3.5 text-blue-700" />
                  <span>
                    צפייה חופשית בהרצאה המלאה — מיקום נוכחי:{' '}
                    <strong dir="ltr" className="font-mono text-slate-900">
                      {formatSecondsMMSS(Math.floor(currentTime))}
                    </strong>
                    {fullDurationSec > 0 && (
                      <>
                        {' '}
                        מתוך{' '}
                        <span dir="ltr" className="font-mono">
                          {formatSecondsMMSS(fullDurationSec)}
                        </span>
                      </>
                    )}
                  </span>
                </span>
                <span className="text-[11px] text-slate-500">
                  דקת הצפייה נשמרת אוטומטית כל 5 שניות
                </span>
              </div>
            )}
          </div>

          {/* Focused Clip Window Box + Toggle Full Lecture + Segment Picker */}
          <div className="p-4 space-y-3 bg-[#F8FAFC] border-t border-slate-200">
            {/* Exact Minutes Indicator + Full Lecture Toggle */}
            <div className="rounded-xl border border-blue-200 bg-blue-50/80 px-4 py-3 flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-start gap-2 text-xs text-blue-950">
                {!isClipMode ? (
                  <>
                    <Film className="w-4 h-4 text-blue-700 shrink-0 mt-0.5" />
                    <span>
                      <strong>מצב הרצאה מלאה ללא חיתוך</strong> — מנגן את ההרצאה השלמה של{' '}
                      {activeTrack.instructor}.
                    </span>
                  </>
                ) : (
                  <>
                    <Scissors className="w-4 h-4 text-blue-700 shrink-0 mt-0.5" />
                    <span>
                      <strong>
                        קטע ממוקד לשיעור זה: דקות{' '}
                        {formatClipStartMMSS(activeSegment.clipStartSeconds)} עד{' '}
                        {formatSecondsMMSS(activeSegment.clipEndSeconds)} (
                        {activeSegment.clipDurationMinutes} דק׳ צפייה
                      </strong>{' '}
                      — הנגן מתחיל ועוצר אוטומטית בקטע זה)
                    </span>
                  </>
                )}
              </div>

              <button
                type="button"
                onClick={handleToggleClipMode}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-bold bg-white hover:bg-blue-100/70 text-blue-800 border border-blue-200 transition-colors shrink-0 cursor-pointer"
              >
                {!isClipMode ? (
                  <>
                    <Scissors className="w-3.5 h-3.5" />
                    <span>חזור לקטע הממוקד ({activeSegment.clipDurationMinutes} דק׳)</span>
                  </>
                ) : (
                  <>
                    <Film className="w-3.5 h-3.5" />
                    <span>החלף להרצאה המלאה</span>
                  </>
                )}
              </button>
            </div>

            {/* Segment Selector (when a track spans multiple videos) */}
            {activeTrack.segments.length > 1 && (
              <div className="flex flex-wrap items-center gap-2">
                <span className="text-xs font-bold text-slate-600 ml-1">
                  קטעים נוספים בפלייליסט:
                </span>
                {activeTrack.segments.map((seg, idx) => (
                  <button
                    key={`${activeTrack.id}-${seg.videoId}-${idx}`}
                    type="button"
                    onClick={() => handleSelectSegment(idx)}
                    className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-semibold transition-colors cursor-pointer ${
                      idx === activeSegmentIdx
                        ? 'bg-blue-700 text-white shadow-xs'
                        : 'bg-white border border-slate-200 text-slate-700 hover:border-blue-300 hover:text-blue-800'
                    }`}
                  >
                    <Play className="w-3 h-3 fill-current" />
                    <span>
                      {seg.label} ({seg.clipDurationMinutes} דק׳)
                    </span>
                  </button>
                ))}
              </div>
            )}

            {/* Pedagogical Note */}
            {activeTrack.pedagogicalNote && (
              <div className="rounded-xl border border-slate-200 bg-white px-3.5 py-2.5 text-xs text-slate-700 flex items-start gap-2">
                <Info className="w-4 h-4 shrink-0 mt-0.5 text-blue-700" />
                <span>
                  <strong className="text-slate-900">{activeTrack.roleLabel}:</strong>{' '}
                  {activeTrack.pedagogicalNote}
                </span>
              </div>
            )}
          </div>
        </>
      )}

      {/* Optional Campus IL Link for CS C */}
      {externalTracks.length > 0 && (
        <div className="p-4 border-t border-slate-200 bg-emerald-50/60 flex flex-wrap items-center justify-between gap-3">
          {externalTracks.map((ext) => (
            <div key={ext.id} className="flex flex-wrap items-center justify-between gap-3 w-full">
              <div className="text-xs text-slate-700">
                <strong className="text-emerald-800">{ext.roleLabel}:</strong> {ext.instructor}
                {ext.weeks && ext.weeks.length > 0 && (
                  <span className="mr-2 px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-800 font-semibold">
                    שבועות {ext.weeks.join(', ')}
                  </span>
                )}
              </div>
              {ext.externalUrl && (
                <a
                  href={ext.externalUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-bold bg-emerald-700 hover:bg-emerald-800 text-white transition-colors"
                >
                  <span>פתח תרגול אינטראקטיבי בקמפוס IL</span>
                  <ExternalLink className="w-3.5 h-3.5" />
                </a>
              )}
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
