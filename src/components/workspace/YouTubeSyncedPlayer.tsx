'use client';

import React, { useCallback, useEffect, useId, useMemo, useRef, useState } from 'react';
import {
  AlertCircle,
  BookmarkCheck,
  ExternalLink,
  GraduationCap,
  Play,
  Radio,
  RotateCcw,
  Users,
  Video,
} from 'lucide-react';
import {
  decodeVideoPointer,
  encodeVideoPointer,
  formatSecondsMMSS,
  resolveUnitVideoTracks,
  type ResolvedVideoTrack,
} from '@/lib/engine/videoResolver';
import type { EEAtomicUnit, EEModule, EEUserState, PlaylistMeta } from '@/types/curriculum';

// Minimal YouTube IFrame Player API types
interface YTPlayer {
  getCurrentTime: () => number;
  seekTo: (seconds: number, allowSeekAhead?: boolean) => void;
  playVideo: () => void;
  pauseVideo: () => void;
  loadPlaylist: (args: {
    list: string;
    listType: 'playlist';
    index?: number;
    startSeconds?: number;
  }) => void;
  cuePlaylist: (args: {
    list: string;
    listType: 'playlist';
    index?: number;
    startSeconds?: number;
  }) => void;
  getVideoData?: () => { video_id?: string; title?: string };
  getPlaylistIndex?: () => number;
  destroy: () => void;
}

interface YTNamespace {
  Player: new (
    elementId: string,
    config: {
      width?: string | number;
      height?: string | number;
      playerVars?: Record<string, string | number | undefined>;
      events?: {
        onReady?: (event: { target: YTPlayer }) => void;
        onStateChange?: (event: { data: number; target: YTPlayer }) => void;
      };
    }
  ) => YTPlayer;
  PlayerState: {
    UNSTARTED: number;
    ENDED: number;
    PLAYING: number;
    PAUSED: number;
    BUFFERING: number;
    CUED: number;
  };
}

declare global {
  interface Window {
    YT?: YTNamespace;
    onYouTubeIframeAPIReady?: () => void;
    __eeYtApiCallbacks?: Array<() => void>;
  }
}

function loadYouTubeIframeAPI(): Promise<YTNamespace> {
  return new Promise((resolve) => {
    if (typeof window === 'undefined') return;
    if (window.YT && window.YT.Player) {
      resolve(window.YT);
      return;
    }

    window.__eeYtApiCallbacks = window.__eeYtApiCallbacks ?? [];
    window.__eeYtApiCallbacks.push(() => {
      if (window.YT) resolve(window.YT);
    });

    const existingScript = document.getElementById('ee-yt-iframe-api');
    if (!existingScript) {
      const prevHandler = window.onYouTubeIframeAPIReady;
      window.onYouTubeIframeAPIReady = () => {
        prevHandler?.();
        const callbacks = window.__eeYtApiCallbacks ?? [];
        window.__eeYtApiCallbacks = [];
        callbacks.forEach((cb) => cb());
      };
      const tag = document.createElement('script');
      tag.id = 'ee-yt-iframe-api';
      tag.src = 'https://www.youtube.com/iframe_api';
      tag.async = true;
      document.head.appendChild(tag);
    }
  });
}

interface YouTubeSyncedPlayerProps {
  unit: EEAtomicUnit;
  moduleData: EEModule | undefined;
  verifiedPlaylists: Record<string, PlaylistMeta>;
  userState: EEUserState;
  shouldResumeSavedPosition: boolean;
  onSyncTimestamp: (videoPointer: string, seconds: number) => void;
}

export function YouTubeSyncedPlayer({
  unit,
  moduleData,
  verifiedPlaylists,
  userState,
  shouldResumeSavedPosition,
  onSyncTimestamp,
}: YouTubeSyncedPlayerProps) {
  const reactId = useId().replace(/:/g, '');
  const containerId = `yt-player-${reactId}`;

  const tracks = useMemo(
    () => resolveUnitVideoTracks(unit, moduleData, verifiedPlaylists),
    [unit, moduleData, verifiedPlaylists]
  );

  const playableTracks = useMemo(
    () => tracks.filter((t) => t.kind !== 'external' && Boolean(t.playlistId)),
    [tracks]
  );
  const externalTracks = useMemo(() => tracks.filter((t) => t.kind === 'external'), [tracks]);

  // Determine initial track & segment from saved video_id if resuming this unit
  const initialSelection = useMemo(() => {
    const savedPtr = shouldResumeSavedPosition ? decodeVideoPointer(userState.video_id) : null;
    if (savedPtr) {
      const matchedTrackIdx = playableTracks.findIndex(
        (t) => t.source === savedPtr.source || t.playlistId === savedPtr.playlistId
      );
      if (matchedTrackIdx >= 0) {
        const segIdx = playableTracks[matchedTrackIdx].segments.findIndex(
          (s) => s.playlistIndex === savedPtr.playlistIndex
        );
        return {
          trackIndex: matchedTrackIdx,
          segmentIndex: segIdx >= 0 ? segIdx : 0,
          startSeconds: Math.max(0, Math.floor(userState.video_timestamp_seconds || 0)),
        };
      }
    }
    return {
      trackIndex: 0,
      segmentIndex: 0,
      startSeconds:
        shouldResumeSavedPosition && userState.last_atomic_unit_id === unit.id
          ? Math.max(0, Math.floor(userState.video_timestamp_seconds || 0))
          : 0,
    };
  }, [
    playableTracks,
    shouldResumeSavedPosition,
    unit.id,
    userState.last_atomic_unit_id,
    userState.video_id,
    userState.video_timestamp_seconds,
  ]);

  const [activeTrackIdx, setActiveTrackIdx] = useState<number>(initialSelection.trackIndex);
  const [activeSegmentIdx, setActiveSegmentIdx] = useState<number>(initialSelection.segmentIndex);
  const [currentSeconds, setCurrentSeconds] = useState<number>(initialSelection.startSeconds);
  const [isPlaying, setIsPlaying] = useState<boolean>(false);
  const [playerReady, setPlayerReady] = useState<boolean>(false);
  const [lastSyncedAtSec, setLastSyncedAtSec] = useState<number | null>(
    initialSelection.startSeconds > 0 ? initialSelection.startSeconds : null
  );

  const playerRef = useRef<YTPlayer | null>(null);
  const pendingSeekRef = useRef<number>(initialSelection.startSeconds);
  const syncCallbackRef = useRef(onSyncTimestamp);
  syncCallbackRef.current = onSyncTimestamp;

  // Reset track & segment when unit changes
  useEffect(() => {
    setActiveTrackIdx(initialSelection.trackIndex);
    setActiveSegmentIdx(initialSelection.segmentIndex);
    setCurrentSeconds(initialSelection.startSeconds);
    pendingSeekRef.current = initialSelection.startSeconds;
    setLastSyncedAtSec(initialSelection.startSeconds > 0 ? initialSelection.startSeconds : null);
  }, [unit.id, initialSelection.trackIndex, initialSelection.segmentIndex, initialSelection.startSeconds]);

  const activeTrack: ResolvedVideoTrack | undefined = playableTracks[activeTrackIdx];
  const activeSegment = activeTrack?.segments[activeSegmentIdx] ?? activeTrack?.segments[0];

  const activeTrackRef = useRef(activeTrack);
  activeTrackRef.current = activeTrack;
  const activeSegmentRef = useRef(activeSegment);
  activeSegmentRef.current = activeSegment;

  const flushTimestampNow = useCallback((explicitSec?: number) => {
    const track = activeTrackRef.current;
    const seg = activeSegmentRef.current;
    if (!track || !track.playlistId || !seg) return;

    let sec = explicitSec;
    if (sec === undefined && playerRef.current) {
      try {
        sec = Math.floor(playerRef.current.getCurrentTime() || 0);
      } catch {
        sec = 0;
      }
    }
    const safeSec = Math.max(0, Math.floor(sec ?? 0));
    let ytVideoId: string | undefined;
    try {
      ytVideoId = playerRef.current?.getVideoData?.()?.video_id;
    } catch {
      ytVideoId = undefined;
    }

    const pointer = encodeVideoPointer({
      source: track.source,
      playlistId: track.playlistId,
      playlistIndex: seg.playlistIndex,
      ytVideoId,
    });

    setCurrentSeconds(safeSec);
    setLastSyncedAtSec(safeSec);
    syncCallbackRef.current(pointer, safeSec);
  }, []);

  // Initialize / update YouTube IFrame Player whenever playlist or segment changes
  useEffect(() => {
    if (!activeTrack?.playlistId || !activeSegment) return;

    let destroyed = false;
    const playlistId = activeTrack.playlistId;
    const playlistIndex = activeSegment.playlistIndex;
    const startSec = pendingSeekRef.current;

    void loadYouTubeIframeAPI().then((YT) => {
      if (destroyed) return;

      // Destroy previous instance cleanly before mounting fresh playlist index
      if (playerRef.current) {
        try {
          playerRef.current.destroy();
        } catch {
          // ignore
        }
        playerRef.current = null;
      }

      setPlayerReady(false);

      const player = new YT.Player(containerId, {
        width: '100%',
        height: '100%',
        playerVars: {
          listType: 'playlist',
          list: playlistId,
          index: playlistIndex,
          start: startSec > 0 ? startSec : undefined,
          rel: 0,
          modestbranding: 1,
          hl: 'he',
          origin: typeof window !== 'undefined' ? window.location.origin : undefined,
        },
        events: {
          onReady: (event) => {
            if (destroyed) return;
            setPlayerReady(true);
            if (startSec > 0) {
              try {
                event.target.cuePlaylist({
                  list: playlistId,
                  listType: 'playlist',
                  index: playlistIndex,
                  startSeconds: startSec,
                });
              } catch {
                // fallback handled by playerVars.start
              }
            }
          },
          onStateChange: (event) => {
            if (destroyed) return;
            const state = event.data;
            if (state === YT.PlayerState.PLAYING) {
              setIsPlaying(true);
              if (pendingSeekRef.current > 2) {
                try {
                  const cur = event.target.getCurrentTime();
                  if (cur < 2) {
                    event.target.seekTo(pendingSeekRef.current, true);
                  }
                } catch {
                  // ignore
                }
                pendingSeekRef.current = 0;
              }
            } else if (state === YT.PlayerState.PAUSED) {
              setIsPlaying(false);
              flushTimestampNow();
            } else if (state === YT.PlayerState.ENDED) {
              setIsPlaying(false);
              flushTimestampNow();
            }
          },
        },
      });

      playerRef.current = player;
    });

    return () => {
      destroyed = true;
      if (playerRef.current) {
        try {
          const cur = Math.floor(playerRef.current.getCurrentTime() || 0);
          if (cur > 0) {
            flushTimestampNow(cur);
          }
          playerRef.current.destroy();
        } catch {
          // ignore
        }
        playerRef.current = null;
      }
    };
  }, [activeTrack?.playlistId, activeSegment?.playlistIndex, containerId, flushTimestampNow]);

  // Periodic sync every 10 seconds while playing + UI clock every 1 second
  useEffect(() => {
    if (!isPlaying) return;
    let tick = 0;
    const interval = window.setInterval(() => {
      tick += 1;
      if (playerRef.current) {
        try {
          const sec = Math.floor(playerRef.current.getCurrentTime() || 0);
          setCurrentSeconds(sec);
          if (tick % 10 === 0) {
            flushTimestampNow(sec);
          }
        } catch {
          // ignore
        }
      }
    }, 1000);

    return () => window.clearInterval(interval);
  }, [isPlaying, flushTimestampNow]);

  const handleSelectTrack = (index: number) => {
    if (index === activeTrackIdx) return;
    pendingSeekRef.current = 0;
    setActiveTrackIdx(index);
    setActiveSegmentIdx(0);
    setCurrentSeconds(0);
  };

  const handleSelectSegment = (segIndex: number) => {
    if (segIndex === activeSegmentIdx) return;
    pendingSeekRef.current = 0;
    setActiveSegmentIdx(segIndex);
    setCurrentSeconds(0);
  };

  const handleResumeSavedSeek = () => {
    const saved = Math.max(0, Math.floor(userState.video_timestamp_seconds || 0));
    if (playerRef.current && saved > 0) {
      try {
        playerRef.current.seekTo(saved, true);
        playerRef.current.playVideo();
      } catch {
        // ignore
      }
    }
  };

  if (playableTracks.length === 0 && externalTracks.length === 0) {
    return (
      <div className="rounded-2xl border border-amber-500/30 bg-amber-500/8 dark:bg-amber-950/20 p-5 flex items-start gap-3">
        <AlertCircle className="w-5 h-5 text-amber-500 shrink-0 mt-0.5" />
        <div className="space-y-1">
          <h3 className="font-bold text-sm text-slate-900 dark:text-white">
            יחידת תיאוריה / השלמת פער ייעודית (ללא הרצאת וידאו משויכת)
          </h3>
          <p className="text-xs text-slate-600 dark:text-slate-300 leading-relaxed">
            יחידה זו ({unit.id}) בנויה לכיסוי ממוקד של נושא סילבוס שלא מופיע בפלייליסטים המצולמים
            או כיחידת גשר קצרה. למד את התקציר המתמטי והדוגמה הפתורה להלן ועבור לתרגול המדורג.
          </p>
        </div>
      </div>
    );
  }

  return (
    <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] overflow-hidden shadow-sm">
      {/* Track Switcher Bar (Lecture <-> Recitation 1-click toggle) */}
      <div className="p-4 border-b border-slate-200 dark:border-slate-800 flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-slate-50/80 dark:bg-[#091326]">
        <div className="flex flex-wrap items-center gap-2">
          {playableTracks.map((track, idx) => {
            const isSelected = idx === activeTrackIdx;
            return (
              <button
                key={track.id}
                type="button"
                onClick={() => handleSelectTrack(idx)}
                className={`inline-flex items-center gap-2 px-3.5 py-2 rounded-xl text-xs font-bold transition-all cursor-pointer ${
                  isSelected
                    ? 'bg-gradient-to-l from-amber-400 to-yellow-500 text-slate-950 shadow-sm'
                    : 'bg-white dark:bg-[#0D1A33] border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-200 hover:border-amber-400/50'
                }`}
              >
                {track.kind === 'lecture' ? (
                  <GraduationCap className="w-4 h-4" />
                ) : (
                  <Users className="w-4 h-4" />
                )}
                <span>{track.kindLabelHe}:</span>
                <span className="font-semibold">{track.instructor}</span>
              </button>
            );
          })}
        </div>

        {/* Synced Timestamp Telemetry */}
        {activeTrack && (
          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg bg-slate-200/70 dark:bg-slate-800 text-slate-800 dark:text-slate-200 font-mono">
              <Radio className={`w-3.5 h-3.5 ${isPlaying ? 'text-rose-500 animate-pulse' : 'text-cyan-500'}`} />
              <span dir="ltr">{formatSecondsMMSS(currentSeconds)}</span>
            </span>

            <button
              type="button"
              onClick={() => flushTimestampNow()}
              title="שמור את השנייה הנוכחית לענן (ee_user_state)"
              className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg bg-emerald-500/15 hover:bg-emerald-500/25 text-emerald-700 dark:text-emerald-300 border border-emerald-500/30 font-semibold transition-colors cursor-pointer"
            >
              <BookmarkCheck className="w-3.5 h-3.5" />
              <span>שמור זמן</span>
            </button>

            {userState.last_atomic_unit_id === unit.id && userState.video_timestamp_seconds > 5 && (
              <button
                type="button"
                onClick={handleResumeSavedSeek}
                className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg bg-amber-500/15 hover:bg-amber-500/25 text-amber-800 dark:text-amber-300 border border-amber-500/30 font-semibold transition-colors cursor-pointer"
              >
                <RotateCcw className="w-3.5 h-3.5" />
                <span>קפוץ ל-{formatSecondsMMSS(userState.video_timestamp_seconds)}</span>
              </button>
            )}

            {activeTrack.playlistUrl && (
              <a
                href={activeTrack.playlistUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg bg-slate-100 dark:bg-slate-800/80 hover:bg-slate-200 dark:hover:bg-slate-700 text-slate-700 dark:text-slate-300 transition-colors"
              >
                <span>YouTube</span>
                <ExternalLink className="w-3 h-3" />
              </a>
            )}
          </div>
        )}
      </div>

      {/* Main YouTube IFrame Embed */}
      {activeTrack && activeSegment && (
        <>
          <div className="relative aspect-video w-full bg-[#050B16]">
            <div id={containerId} className="w-full h-full" />
            {!playerReady && (
              <div className="pointer-events-none absolute inset-0 flex flex-col items-center justify-center bg-[#060E1F]/90 text-slate-300 gap-2">
                <Video className="w-8 h-8 text-amber-400 animate-pulse" />
                <span className="text-xs font-medium">
                  טוען נגן YouTube מסונכרן ({activeTrack.instructor} · {activeSegment.label})...
                </span>
              </div>
            )}
          </div>

          {/* Segment Chips & Pedagogical Note */}
          <div className="p-4 space-y-3 bg-slate-50/50 dark:bg-[#091326]/60">
            <div className="flex flex-wrap items-center gap-2">
              <span className="text-xs font-bold text-slate-600 dark:text-slate-300 ml-1">
                שיעורים ממופים ליחידה:
              </span>
              {activeTrack.segments.map((seg, idx) => (
                <button
                  key={`${activeTrack.id}-${seg.playlistIndex}-${idx}`}
                  type="button"
                  onClick={() => handleSelectSegment(idx)}
                  className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-bold transition-all cursor-pointer ${
                    idx === activeSegmentIdx
                      ? 'bg-sky-600 text-white shadow-sm'
                      : 'bg-white dark:bg-[#0D1A33] border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-300 hover:border-sky-400'
                  }`}
                >
                  <Play className="w-3 h-3 fill-current" />
                  <span>{seg.label}</span>
                </button>
              ))}

              {lastSyncedAtSec !== null && (
                <span className="mr-auto text-[11px] text-emerald-700 dark:text-emerald-300">
                  סנכרון אוטומטי פעיל (נשמר: {formatSecondsMMSS(lastSyncedAtSec)})
                </span>
              )}
            </div>

            {activeTrack.note && (
              <div className="rounded-xl border border-amber-500/30 bg-amber-500/10 px-3.5 py-2 text-xs text-amber-900 dark:text-amber-200 flex items-start gap-2">
                <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-500" />
                <span>
                  <strong>הערת סדר פדגוגי מאומתת:</strong> {activeTrack.note}
                </span>
              </div>
            )}
          </div>
        </>
      )}

      {/* External interactive platform links (e.g., Campus IL for CS C) */}
      {externalTracks.length > 0 && (
        <div className="p-4 border-t border-slate-200 dark:border-slate-800 bg-emerald-500/[0.06] flex flex-wrap items-center justify-between gap-3">
          {externalTracks.map((ext) => (
            <div key={ext.id} className="flex flex-wrap items-center justify-between gap-3 w-full">
              <div className="text-xs text-slate-700 dark:text-slate-200">
                <strong className="text-emerald-700 dark:text-emerald-300">{ext.kindLabelHe}:</strong>{' '}
                {ext.instructor}
                {ext.weeks && ext.weeks.length > 0 && (
                  <span className="mr-2 font-mono text-[11px] px-2 py-0.5 rounded bg-emerald-500/15 text-emerald-700 dark:text-emerald-300">
                    שבועות {ext.weeks.join(', ')}
                  </span>
                )}
              </div>
              {ext.externalUrl && (
                <a
                  href={ext.externalUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-bold bg-emerald-600 hover:bg-emerald-500 text-white transition-colors"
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
