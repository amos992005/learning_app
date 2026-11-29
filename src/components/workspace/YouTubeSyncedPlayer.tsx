'use client';

import React, { useCallback, useEffect, useId, useMemo, useRef, useState } from 'react';
import {
  BookmarkCheck,
  ExternalLink,
  GraduationCap,
  Info,
  Play,
  RotateCcw,
  Users,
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
  getVideoData?: () => { video_id?: string; title?: string };
  destroy: () => void;
}

interface YTNamespace {
  Player: new (
    elementId: string,
    config: {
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
  const iframeId = `yt-frame-${reactId}`;

  const tracks = useMemo(
    () => resolveUnitVideoTracks(unit, moduleData, verifiedPlaylists),
    [unit, moduleData, verifiedPlaylists]
  );

  const playableTracks = useMemo(
    () => tracks.filter((t) => t.kind !== 'external' && Boolean(t.playlistId)),
    [tracks]
  );
  const externalTracks = useMemo(() => tracks.filter((t) => t.kind === 'external'), [tracks]);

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
  const [lastSyncedAtSec, setLastSyncedAtSec] = useState<number | null>(
    initialSelection.startSeconds > 0 ? initialSelection.startSeconds : null
  );

  const playerRef = useRef<YTPlayer | null>(null);
  const pendingSeekRef = useRef<number>(initialSelection.startSeconds);
  const syncCallbackRef = useRef(onSyncTimestamp);
  syncCallbackRef.current = onSyncTimestamp;

  useEffect(() => {
    setActiveTrackIdx(initialSelection.trackIndex);
    setActiveSegmentIdx(initialSelection.segmentIndex);
    setCurrentSeconds(initialSelection.startSeconds);
    pendingSeekRef.current = initialSelection.startSeconds;
    setLastSyncedAtSec(initialSelection.startSeconds > 0 ? initialSelection.startSeconds : null);
  }, [
    unit.id,
    initialSelection.trackIndex,
    initialSelection.segmentIndex,
    initialSelection.startSeconds,
  ]);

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

  // Direct embed URL: loads YouTube immediately even before/without JS API!
  const embedSrc = useMemo(() => {
    if (!activeTrack?.playlistId || !activeSegment) return '';
    const params = new URLSearchParams({
      listType: 'playlist',
      list: activeTrack.playlistId,
      index: String(activeSegment.playlistIndex),
      enablejsapi: '1',
      rel: '0',
      modestbranding: '1',
      hl: 'he',
    });
    if (pendingSeekRef.current > 0) {
      params.set('start', String(pendingSeekRef.current));
    }
    return `https://www.youtube.com/embed/videoseries?${params.toString()}`;
  }, [activeTrack?.playlistId, activeSegment]);

  // Progressive enhancement: attach YouTube IFrame API to the already-mounted <iframe> for timestamp sync
  useEffect(() => {
    if (!embedSrc) return;
    let destroyed = false;

    void loadYouTubeIframeAPI().then((YT) => {
      if (destroyed) return;
      const iframeEl = document.getElementById(iframeId);
      if (!iframeEl) return;

      try {
        const player = new YT.Player(iframeId, {
          events: {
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
              } else if (
                state === YT.PlayerState.PAUSED ||
                state === YT.PlayerState.ENDED
              ) {
                setIsPlaying(false);
                flushTimestampNow();
              }
            },
          },
        });
        playerRef.current = player;
      } catch {
        // Iframe still plays natively even if postMessage bridge is restricted
      }
    });

    return () => {
      destroyed = true;
      if (playerRef.current) {
        try {
          const cur = Math.floor(playerRef.current.getCurrentTime() || 0);
          if (cur > 0) flushTimestampNow(cur);
          playerRef.current.destroy();
        } catch {
          // ignore
        }
        playerRef.current = null;
      }
    };
  }, [embedSrc, iframeId, flushTimestampNow]);

  // Periodic 10s timestamp sync while playing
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

  const externalYouTubeUrl =
    activeTrack?.playlistUrl ||
    (activeTrack?.playlistId
      ? `https://www.youtube.com/playlist?list=${activeTrack.playlistId}`
      : undefined);

  if (playableTracks.length === 0 && externalTracks.length === 0) {
    return null;
  }

  return (
    <div className="rounded-2xl border border-slate-200 bg-white overflow-hidden shadow-sm">
      {/* Top Video Controls Bar */}
      <div className="p-4 border-b border-slate-200 bg-[#F8FAFC] flex flex-wrap items-center justify-between gap-3">
        {/* Track Switcher (Lecture / Recitation) */}
        <div className="flex flex-wrap items-center gap-2">
          {playableTracks.map((track, idx) => {
            const isSelected = idx === activeTrackIdx;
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
                {track.kind === 'lecture' ? (
                  <GraduationCap className="w-4 h-4" />
                ) : (
                  <Users className="w-4 h-4" />
                )}
                <span>{track.kindLabelHe}:</span>
                <span className="font-medium">{track.instructor}</span>
              </button>
            );
          })}
        </div>

        {/* Prominent External YouTube Button + Timestamp Controls */}
        <div className="flex flex-wrap items-center gap-2 text-xs">
          {activeTrack && (
            <button
              type="button"
              onClick={() => flushTimestampNow()}
              title="שמור את הדקה הנוכחית בסרטון"
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-white border border-slate-200 text-slate-700 hover:bg-slate-100 font-semibold transition-colors cursor-pointer"
            >
              <BookmarkCheck className="w-3.5 h-3.5 text-emerald-700" />
              <span>שמור מיקום ({formatSecondsMMSS(currentSeconds)})</span>
            </button>
          )}

          {userState.last_atomic_unit_id === unit.id && userState.video_timestamp_seconds > 5 && (
            <button
              type="button"
              onClick={handleResumeSavedSeek}
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-amber-50 border border-amber-200 text-amber-900 hover:bg-amber-100/70 font-semibold transition-colors cursor-pointer"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              <span>חזור ל-{formatSecondsMMSS(userState.video_timestamp_seconds)}</span>
            </button>
          )}

          {externalYouTubeUrl && (
            <a
              href={externalYouTubeUrl}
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

      {/* Bulletproof Immediate YouTube IFrame */}
      {activeTrack && activeSegment && embedSrc && (
        <>
          <div className="relative aspect-video w-full bg-slate-900">
            <iframe
              key={`${activeTrack.playlistId}-${activeSegment.playlistIndex}`}
              id={iframeId}
              src={embedSrc}
              title={`${activeTrack.instructor} — ${activeSegment.label}`}
              className="w-full h-full border-0"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
              allowFullScreen
            />
          </div>

          {/* Lecture Segment Picker & Note */}
          <div className="p-4 space-y-3 bg-[#F8FAFC] border-t border-slate-200">
            <div className="flex flex-wrap items-center gap-2">
              <span className="text-xs font-bold text-slate-600 ml-1">
                שיעורים מומלצים בפלייליסט:
              </span>
              {activeTrack.segments.map((seg, idx) => (
                <button
                  key={`${activeTrack.id}-${seg.playlistIndex}-${idx}`}
                  type="button"
                  onClick={() => handleSelectSegment(idx)}
                  className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-semibold transition-colors cursor-pointer ${
                    idx === activeSegmentIdx
                      ? 'bg-blue-700 text-white shadow-xs'
                      : 'bg-white border border-slate-200 text-slate-700 hover:border-blue-300 hover:text-blue-800'
                  }`}
                >
                  <Play className="w-3 h-3 fill-current" />
                  <span>{seg.label}</span>
                </button>
              ))}

              {lastSyncedAtSec !== null && lastSyncedAtSec > 0 && (
                <span className="mr-auto text-xs text-emerald-700 font-medium">
                  מיקום אחרון שנשמר: {formatSecondsMMSS(lastSyncedAtSec)}
                </span>
              )}
            </div>

            {activeTrack.note && (
              <div className="rounded-xl border border-blue-200/80 bg-blue-50/60 px-3.5 py-2.5 text-xs text-slate-700 flex items-start gap-2">
                <Info className="w-4 h-4 shrink-0 mt-0.5 text-blue-700" />
                <span>{activeTrack.note}</span>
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
                <strong className="text-emerald-800">{ext.kindLabelHe}:</strong> {ext.instructor}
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
