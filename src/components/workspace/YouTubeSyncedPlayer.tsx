'use client';

import React, { useEffect, useMemo, useState } from 'react';
import {
  BookmarkCheck,
  Check,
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
  formatSecondsMMSS,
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
}

export function YouTubeSyncedPlayer({
  unit,
  moduleData,
  siblingUnits,
  verifiedPlaylists,
  userState,
  shouldResumeSavedPosition,
  onSyncTimestamp,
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

  const initialSelection = useMemo(() => {
    const isSameUnit = userState.last_atomic_unit_id === unit.id;
    const savedPtr =
      shouldResumeSavedPosition || isSameUnit ? decodeVideoPointer(userState.video_id) : null;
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
          savedSeconds:
            shouldResumeSavedPosition && isSameUnit
              ? Math.max(0, Math.floor(userState.video_timestamp_seconds || 0))
              : 0,
        };
      }
    }
    return {
      trackIndex: 0,
      segmentIndex: 0,
      savedSeconds:
        shouldResumeSavedPosition && isSameUnit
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
  const [customStartSeconds, setCustomStartSeconds] = useState<number | null>(
    initialSelection.savedSeconds > 0 ? initialSelection.savedSeconds : null
  );
  const [fullLectureMode, setFullLectureMode] = useState<boolean>(false);
  const [showBookmarkInput, setShowBookmarkInput] = useState<boolean>(false);
  const [bookmarkText, setBookmarkText] = useState<string>(
    initialSelection.savedSeconds > 0 ? formatSecondsMMSS(initialSelection.savedSeconds) : ''
  );
  const [bookmarkSavedFlash, setBookmarkSavedFlash] = useState<boolean>(false);

  useEffect(() => {
    setActiveTrackIdx(initialSelection.trackIndex);
    setActiveSegmentIdx(initialSelection.segmentIndex);
    setCustomStartSeconds(
      initialSelection.savedSeconds > 0 ? initialSelection.savedSeconds : null
    );
    setFullLectureMode(false);
    setBookmarkText(
      initialSelection.savedSeconds > 0 ? formatSecondsMMSS(initialSelection.savedSeconds) : ''
    );
    setShowBookmarkInput(false);
  }, [
    unit.id,
    initialSelection.trackIndex,
    initialSelection.segmentIndex,
    initialSelection.savedSeconds,
  ]);

  const activeTrack: ResolvedVideoTrack | undefined = playableTracks[activeTrackIdx];
  const activeSegment = activeTrack?.segments[activeSegmentIdx] ?? activeTrack?.segments[0];

  const effectiveStartSeconds = useMemo(() => {
    if (!activeSegment) return 0;
    if (customStartSeconds !== null && customStartSeconds >= 0) {
      if (fullLectureMode) return customStartSeconds;
      // In focused clip mode, only apply custom start if it lies cleanly inside the clip window
      if (
        customStartSeconds >= activeSegment.clipStartSeconds &&
        customStartSeconds < activeSegment.clipEndSeconds - 15
      ) {
        return customStartSeconds;
      }
    }
    return fullLectureMode ? 0 : activeSegment.clipStartSeconds;
  }, [activeSegment, customStartSeconds, fullLectureMode]);

  const embedSrc = useMemo(() => {
    if (!activeSegment?.videoId) return '';
    if (fullLectureMode) {
      return buildDirectEmbedUrl(activeSegment.videoId, effectiveStartSeconds);
    }
    return buildDirectEmbedUrl(
      activeSegment.videoId,
      effectiveStartSeconds,
      activeSegment.clipEndSeconds
    );
  }, [activeSegment, effectiveStartSeconds, fullLectureMode]);

  const watchUrl = useMemo(() => {
    if (!activeSegment?.videoId) return activeTrack?.playlistUrl;
    return buildDirectWatchUrl(
      activeSegment.videoId,
      activeTrack?.playlistId,
      effectiveStartSeconds
    );
  }, [activeSegment?.videoId, activeTrack?.playlistId, activeTrack?.playlistUrl, effectiveStartSeconds]);

  const persistSelection = (track: ResolvedVideoTrack | undefined, segIdx: number, sec: number) => {
    const seg = track?.segments[segIdx] ?? track?.segments[0];
    if (!track?.playlistId || !seg) return;
    const pointer = encodeVideoPointer({
      source: track.source,
      playlistId: track.playlistId,
      playlistIndex: seg.playlistIndex,
      ytVideoId: seg.videoId,
    });
    onSyncTimestamp(pointer, Math.max(0, Math.floor(sec)));
  };

  const handleSelectTrack = (index: number) => {
    if (index === activeTrackIdx) return;
    setActiveTrackIdx(index);
    setActiveSegmentIdx(0);
    setCustomStartSeconds(null);
    setFullLectureMode(false);
    setBookmarkText('');
    const nextTrack = playableTracks[index];
    persistSelection(nextTrack, 0, nextTrack?.clipStartSeconds ?? 0);
  };

  const handleSelectSegment = (segIndex: number) => {
    if (segIndex === activeSegmentIdx) return;
    setActiveSegmentIdx(segIndex);
    setCustomStartSeconds(null);
    setFullLectureMode(false);
    setBookmarkText('');
    const nextSeg = activeTrack?.segments[segIndex];
    persistSelection(activeTrack, segIndex, nextSeg?.clipStartSeconds ?? 0);
  };

  const handleSaveManualBookmark = (e: React.FormEvent) => {
    e.preventDefault();
    const parsed = parseMMSSInput(bookmarkText);
    if (parsed === null || !activeTrack || !activeSegment) return;
    setCustomStartSeconds(parsed);
    // If the user bookmarked a time past the focused clip end, automatically switch to full lecture mode
    if (parsed >= activeSegment.clipEndSeconds - 10) {
      setFullLectureMode(true);
    }
    persistSelection(activeTrack, activeSegmentIdx, parsed);
    setBookmarkSavedFlash(true);
    setShowBookmarkInput(false);
    window.setTimeout(() => setBookmarkSavedFlash(false), 2500);
  };

  const handleResumeSavedSeek = () => {
    const saved = Math.max(0, Math.floor(userState.video_timestamp_seconds || 0));
    if (saved > 0) {
      setCustomStartSeconds(saved);
      if (activeSegment && saved >= activeSegment.clipEndSeconds - 10) {
        setFullLectureMode(true);
      }
    }
  };

  if (playableTracks.length === 0 && externalTracks.length === 0) {
    return null;
  }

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

        {/* Bookmark + Direct Watch in YouTube Button */}
        <div className="flex flex-wrap items-center gap-2 text-xs">
          {activeSegment && (
            <button
              type="button"
              onClick={() => setShowBookmarkInput((v) => !v)}
              title="שמור את הדקה שבה עצרת בסרטון כדי להמשיך ממנה בפעם הבאה"
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-white border border-slate-200 text-slate-700 hover:bg-slate-100 font-semibold transition-colors cursor-pointer"
            >
              {bookmarkSavedFlash ? (
                <>
                  <Check className="w-3.5 h-3.5 text-emerald-700" />
                  <span className="text-emerald-800">
                    נשמר ({formatSecondsMMSS(effectiveStartSeconds)})
                  </span>
                </>
              ) : (
                <>
                  <BookmarkCheck className="w-3.5 h-3.5 text-emerald-700" />
                  <span>
                    {customStartSeconds !== null && customStartSeconds > 0
                      ? `עצרת ב-${formatSecondsMMSS(customStartSeconds)}`
                      : 'שמור דקת צפייה'}
                  </span>
                </>
              )}
            </button>
          )}

          {userState.last_atomic_unit_id === unit.id &&
            userState.video_timestamp_seconds > 5 &&
            customStartSeconds !== userState.video_timestamp_seconds && (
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
                דקות {formatSecondsMMSS(activeSegment.clipStartSeconds)}–
                {formatSecondsMMSS(activeSegment.clipEndSeconds)} (
                {activeSegment.clipDurationMinutes} דק׳ בלבד)
              </strong>{' '}
              הרלוונטיות לשיעור זה. המקור השני הוא <strong className="text-slate-900">רשות</strong>{' '}
              למי שרוצה הסבר נוסף או תרגול.
            </p>
          ) : (
            <p>
              <strong className="text-slate-900">צפייה ממוקדת:</strong> אין צורך לצפות בהרצאה שלמה —
              הנגן חתוך אוטומטית רק ל-
              <strong className="text-blue-900">
                דקות {formatSecondsMMSS(activeSegment.clipStartSeconds)}–
                {formatSecondsMMSS(activeSegment.clipEndSeconds)} (
                {activeSegment.clipDurationMinutes} דק׳ בלבד)
              </strong>{' '}
              הרלוונטיות לשיעור זה.
            </p>
          )}
        </div>
      )}

      {/* Optional compact bookmark bar */}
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

      {/* Direct Single-Video YouTube Embed (Focused Start..End Clip, 100% Error-153 Proof) */}
      {activeTrack && activeSegment && embedSrc && (
        <>
          <div className="relative aspect-video w-full bg-slate-900">
            <iframe
              key={`${activeSegment.videoId}-${effectiveStartSeconds}-${fullLectureMode ? 'full' : activeSegment.clipEndSeconds}`}
              src={embedSrc}
              title={`${activeTrack.instructor} — ${activeSegment.label}`}
              className="w-full h-full border-0"
              referrerPolicy="strict-origin-when-cross-origin"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
              allowFullScreen
            />
          </div>

          {/* Focused Clip Window Box + Toggle Full Lecture + Segment Picker */}
          <div className="p-4 space-y-3 bg-[#F8FAFC] border-t border-slate-200">
            {/* Exact Minutes Indicator + Full Lecture Toggle */}
            <div className="rounded-xl border border-blue-200 bg-blue-50/80 px-4 py-3 flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-start gap-2 text-xs text-blue-950">
                {fullLectureMode ? (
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
                        קטע ממוקד לשיעור זה: דקות {formatSecondsMMSS(activeSegment.clipStartSeconds)}{' '}
                        עד {formatSecondsMMSS(activeSegment.clipEndSeconds)} (
                        {activeSegment.clipDurationMinutes} דק׳ צפייה
                      </strong>{' '}
                      — הנגן מתחיל ועוצר אוטומטית בקטע זה)
                    </span>
                  </>
                )}
              </div>

              <button
                type="button"
                onClick={() => setFullLectureMode((v) => !v)}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-bold bg-white hover:bg-blue-100/70 text-blue-800 border border-blue-200 transition-colors shrink-0 cursor-pointer"
              >
                {fullLectureMode ? (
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
