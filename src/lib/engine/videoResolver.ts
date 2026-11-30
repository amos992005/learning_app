import {
  getBarYehudaVideoId,
  getDirectVideoId,
} from '@/data/youtubePlaylistVideoIds';
import type { EEAtomicUnit, EEModule, PlaylistMeta, UnitVideoResource } from '@/types/curriculum';

export type VideoTrackKind = 'lecture' | 'recitation' | 'external';

export interface ResolvedVideoSegment {
  label: string;
  playlistIndex: number; // 0-based YouTube playlist index
  rawItem: string | number;
  videoId: string; // Exact 11-character YouTube videoId
  clipStartSeconds: number; // Focused clip start in seconds
  clipEndSeconds: number; // Focused clip end in seconds
  clipDurationMinutes: number; // Focused clip length in minutes (typically 10-15)
  embedUrl: string; // Focused single-video embed URL with &start=...&end=...
  fullEmbedUrl: string; // Full unclipped single-video embed URL
  watchUrl: string; // Direct YouTube watch URL with &list=... (and &t=...s if start > 0)
}

export interface ResolvedVideoTrack {
  id: string;
  source: string;
  kind: VideoTrackKind;
  kindLabelHe: string;
  instructor: string;
  isPrimary: boolean;
  roleLabel: string;
  pedagogicalNote: string;
  clipStartSeconds: number;
  clipEndSeconds: number;
  clipDurationMinutes: number;
  playlistId?: string;
  playlistUrl?: string;
  externalUrl?: string;
  note?: string;
  weeks?: number[];
  segments: ResolvedVideoSegment[];
}

/** Alias matching pedagogical spec terminology */
export type ResolvedVideoSource = ResolvedVideoTrack;

const LECTURE_SOURCES = new Set(['chilag', 'censor', 'bar_yehuda', 'dado']);
const RECITATION_SOURCES = new Set(['malek', 'marmor', 'nabwani', 'livio']);

const SOURCE_LABELS_HE: Record<
  string,
  { kind: VideoTrackKind; kindLabelHe: string; defaultInstructor: string }
> = {
  chilag: { kind: 'lecture', kindLabelHe: 'הרצאה', defaultInstructor: "פרופ' דוד צ'ילג" },
  malek: { kind: 'recitation', kindLabelHe: 'תרגול', defaultInstructor: 'ד"ר עליזה מלק' },
  censor: { kind: 'lecture', kindLabelHe: 'הרצאה', defaultInstructor: "פרופ' אביב צנזור" },
  marmor: { kind: 'recitation', kindLabelHe: 'תרגול', defaultInstructor: 'עופר מרמור' },
  bar_yehuda: { kind: 'lecture', kindLabelHe: 'הרצאה', defaultInstructor: "פרופ' ראובן בר-יהודה" },
  nabwani: { kind: 'recitation', kindLabelHe: 'תרגול', defaultInstructor: "נג'יב נבוואני" },
  dado: { kind: 'lecture', kindLabelHe: "הרצאה (1מ')", defaultInstructor: "פרופ' שלמה דדו" },
  livio: { kind: 'recitation', kindLabelHe: 'השלמה / יסודות', defaultInstructor: "פרופ' מריו ליביו" },
  campus_il: { kind: 'external', kindLabelHe: 'קמפוס IL', defaultInstructor: 'הטכניון — קמפוס IL' },
};

/**
 * Exact chapter video counts for Bar-Yehuda's 87-video C playlist (PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf):
 * Ch 1: 8, Ch 2: 4, Ch 3: 12, Ch 4: 12, Ch 5: 4, Ch 6: 8, Ch 7: 10, Ch 8: 7, Ch 9: 7, Ch 10: 9, Ch 11: 6 (= 87)
 */
const BAR_YEHUDA_CHAPTER_COUNTS: Record<number, number> = {
  1: 8,
  2: 4,
  3: 12,
  4: 12,
  5: 4,
  6: 8,
  7: 10,
  8: 7,
  9: 7,
  10: 9,
  11: 6,
};

function barYehudaUnitToIndex(chapter: number, sub: number): number {
  let offset = 0;
  for (let ch = 1; ch < chapter; ch++) {
    offset += BAR_YEHUDA_CHAPTER_COUNTS[ch] ?? 0;
  }
  return Math.max(0, offset + (sub - 1));
}

/**
 * Build a clean direct single-video YouTube embed URL that prevents Error 153
 * across desktop, mobile Safari/Chrome, and GitHub Pages (`github.io`).
 * Never uses `listType=playlist`, `videoseries`, `origin=`, or `enablejsapi=1`.
 * When `endSeconds` is provided (> startSeconds), YouTube starts at `start` and stops cleanly at `end`.
 */
export function buildDirectEmbedUrl(
  videoId: string,
  startSeconds = 0,
  endSeconds?: number
): string {
  const safeStart = Math.max(0, Math.floor(startSeconds || 0));
  const safeEnd =
    typeof endSeconds === 'number' && Number.isFinite(endSeconds)
      ? Math.floor(endSeconds)
      : undefined;

  let url = `https://www.youtube.com/embed/${videoId}?playsinline=1&rel=0`;
  if (safeEnd !== undefined && safeEnd > safeStart) {
    url += `&start=${safeStart}&end=${safeEnd}`;
  } else if (safeStart > 0) {
    url += `&start=${safeStart}`;
  }
  return url;
}

/**
 * Build a direct YouTube watch URL pointing to the exact video within its playlist
 * (and optional start timestamp) so mobile & desktop open the exact lesson segment immediately.
 */
export function buildDirectWatchUrl(
  videoId: string,
  playlistId?: string,
  startSeconds = 0
): string {
  const safeStart = Math.max(0, Math.floor(startSeconds || 0));
  let url = `https://www.youtube.com/watch?v=${videoId}`;
  if (playlistId) {
    url += `&list=${playlistId}`;
  }
  if (safeStart > 0) {
    url += `&t=${safeStart}s`;
  }
  return url;
}

function getUnitNumberSuffix(unitId: string): number {
  const match = unitId.match(/-U(\d+)$/i);
  return match ? Number(match[1]) : 1;
}

/**
 * Count how many EARLIER sibling units in the same module also reference the exact same
 * `(source, rawItem)` video. Used to slice a shared 45-50 min Technion lecture sequentially
 * across U1 -> U2 -> U3 -> U4 without overlapping minutes.
 */
function countEarlierSiblingOccurrences(
  unit: EEAtomicUnit,
  siblingUnits: EEAtomicUnit[] | undefined,
  source: string,
  rawItem: string | number
): number {
  if (!siblingUnits || siblingUnits.length <= 1) return 0;
  const targetRaw = String(rawItem).trim().toLowerCase();
  let count = 0;

  for (const sib of siblingUnits) {
    if (sib.id === unit.id) continue;
    if (sib.order_index >= unit.order_index) continue;
    const resources = Array.isArray(sib.video_resources_json) ? sib.video_resources_json : [];
    const usesSame = resources.some((vr) => {
      if (vr.source !== source) return false;
      const items = vr.items ?? [];
      return items.some((it) => String(it).trim().toLowerCase() === targetRaw);
    });
    if (usesSame) count += 1;
  }

  return count;
}

/**
 * Compute a focused 10-15 minute clip window (`clipStartSeconds` .. `clipEndSeconds`)
 * tailored to the unit's position in the module and whether sibling units share the same video.
 */
function computeClipWindow(params: {
  unit: EEAtomicUnit;
  siblingUnits?: EEAtomicUnit[];
  source: string;
  rawItem: string | number;
  videoId: string;
  segmentIndexInTrack: number;
}): { clipStartSeconds: number; clipEndSeconds: number; clipDurationMinutes: number } {
  const { unit, siblingUnits, source, rawItem, videoId, segmentIndexInTrack } = params;

  // 1. High-precision pedagogical overrides for anchor opening units
  if (unit.id === 'BRG-01-U1' && videoId === 'kFlHwC7epHM') {
    // Prof. Censor Lecture #01: 00:00-12:30 (intro to university mathematical language before Calculus axioms)
    return { clipStartSeconds: 0, clipEndSeconds: 750, clipDurationMinutes: 13 };
  }
  if (unit.id === 'CALC-01-U1' && videoId === 'kFlHwC7epHM') {
    // Prof. Censor Lecture #01 continuation: 12:30-26:30 (real numbers field & order axioms)
    return { clipStartSeconds: 750, clipEndSeconds: 1590, clipDurationMinutes: 14 };
  }
  if (source === 'nabwani' && String(rawItem).toLowerCase() === 'intro') {
    // Nabwani Intro & Admin is 9:31 total
    return { clipStartSeconds: 0, clipEndSeconds: 570, clipDurationMinutes: 10 };
  }

  // 2. Check if earlier sibling units in this module share this exact lecture video
  const sharedOcc = countEarlierSiblingOccurrences(unit, siblingUnits, source, rawItem);

  if (sharedOcc === 1) {
    // Second unit sharing this lecture (e.g. U2 after U1, or U3 after U2): 13:00-27:00 (14 min)
    return { clipStartSeconds: 780, clipEndSeconds: 1620, clipDurationMinutes: 14 };
  }
  if (sharedOcc === 2) {
    // Third unit sharing this lecture (e.g. U3 after U1 & U2): 27:00-40:00 (13 min, fits safely inside 41+ min)
    return { clipStartSeconds: 1620, clipEndSeconds: 2400, clipDurationMinutes: 13 };
  }
  if (sharedOcc >= 3) {
    // Fourth unit sharing this lecture: 30:00-44:00 (14 min)
    return { clipStartSeconds: 1800, clipEndSeconds: 2640, clipDurationMinutes: 14 };
  }

  // 3. Dedicated video for this unit (not shared with an earlier sibling)
  if (source === 'bar_yehuda') {
    // Bar-Yehuda videos are already short micro-lectures (5-20 min); cap gently at 12 min
    return { clipStartSeconds: 0, clipEndSeconds: 720, clipDurationMinutes: 12 };
  }

  const unitSuffix = getUnitNumberSuffix(unit.id);
  if (unitSuffix === 1 && segmentIndexInTrack === 0) {
    // U1 opening segment: 00:00-13:00 (13 focused minutes)
    return { clipStartSeconds: 0, clipEndSeconds: 780, clipDurationMinutes: 13 };
  }

  // Dedicated video for U2/U3/U4 or follow-up segment: 00:00-14:00 (14 focused minutes)
  return { clipStartSeconds: 0, clipEndSeconds: 840, clipDurationMinutes: 14 };
}

function makeSegment(params: {
  unit: EEAtomicUnit;
  siblingUnits?: EEAtomicUnit[];
  source: string;
  label: string;
  playlistIndex: number;
  rawItem: string | number;
  playlistId: string | undefined;
  explicitVideoId?: string;
  segmentIndexInTrack: number;
}): ResolvedVideoSegment | null {
  const {
    unit,
    siblingUnits,
    source,
    label,
    playlistIndex,
    rawItem,
    playlistId,
    explicitVideoId,
    segmentIndexInTrack,
  } = params;
  const videoId =
    explicitVideoId || (playlistId ? getDirectVideoId(playlistId, playlistIndex) : undefined);
  if (!videoId) return null;

  const { clipStartSeconds, clipEndSeconds, clipDurationMinutes } = computeClipWindow({
    unit,
    siblingUnits,
    source,
    rawItem,
    videoId,
    segmentIndexInTrack,
  });

  return {
    label,
    playlistIndex,
    rawItem,
    videoId,
    clipStartSeconds,
    clipEndSeconds,
    clipDurationMinutes,
    embedUrl: buildDirectEmbedUrl(videoId, clipStartSeconds, clipEndSeconds),
    fullEmbedUrl: buildDirectEmbedUrl(videoId, 0),
    watchUrl: buildDirectWatchUrl(videoId, playlistId, clipStartSeconds),
  };
}

function expandSegments(
  unit: EEAtomicUnit,
  siblingUnits: EEAtomicUnit[] | undefined,
  source: string,
  playlistId: string | undefined,
  items: Array<number | string> = []
): ResolvedVideoSegment[] {
  const segments: ResolvedVideoSegment[] = [];

  for (const raw of items) {
    if (source === 'nabwani') {
      if (typeof raw === 'string' && raw.toLowerCase() === 'intro') {
        const seg = makeSegment({
          unit,
          siblingUnits,
          source,
          label: 'מבוא (Intro)',
          playlistIndex: 0,
          rawItem: raw,
          playlistId,
          segmentIndexInTrack: segments.length,
        });
        if (seg) segments.push(seg);
      } else {
        const n = Number(raw);
        if (!Number.isNaN(n)) {
          // Nabwani playlist has Intro at index 0, so Tutorial #n is at index n
          const seg = makeSegment({
            unit,
            siblingUnits,
            source,
            label: `תרגול #${n}`,
            playlistIndex: Math.max(0, n),
            rawItem: raw,
            playlistId,
            segmentIndexInTrack: segments.length,
          });
          if (seg) segments.push(seg);
        }
      }
      continue;
    }

    if (source === 'bar_yehuda') {
      const str = String(raw).trim();
      const rangeMatch = str.match(/^(\d+)\.(\d+)\s*-\s*(\d+)\.(\d+)$/);
      if (rangeMatch) {
        const ch1 = Number(rangeMatch[1]);
        const s1 = Number(rangeMatch[2]);
        const ch2 = Number(rangeMatch[3]);
        const s2 = Number(rangeMatch[4]);
        if (ch1 === ch2 && s2 >= s1) {
          for (let s = s1; s <= s2; s++) {
            const chapterKey = `${ch1}.${s}`;
            const seg = makeSegment({
              unit,
              siblingUnits,
              source,
              label: `יחידה ${chapterKey}`,
              playlistIndex: barYehudaUnitToIndex(ch1, s),
              rawItem: chapterKey,
              playlistId,
              explicitVideoId: getBarYehudaVideoId(chapterKey),
              segmentIndexInTrack: segments.length,
            });
            if (seg) segments.push(seg);
          }
          continue;
        }
      }
      const singleMatch = str.match(/^(\d+)\.(\d+)$/);
      if (singleMatch) {
        const ch = Number(singleMatch[1]);
        const s = Number(singleMatch[2]);
        const chapterKey = `${ch}.${s}`;
        const seg = makeSegment({
          unit,
          siblingUnits,
          source,
          label: `יחידה ${chapterKey}`,
          playlistIndex: barYehudaUnitToIndex(ch, s),
          rawItem: str,
          playlistId,
          explicitVideoId: getBarYehudaVideoId(chapterKey),
          segmentIndexInTrack: segments.length,
        });
        if (seg) segments.push(seg);
        continue;
      }
      const num = Number(str);
      if (!Number.isNaN(num)) {
        const seg = makeSegment({
          unit,
          siblingUnits,
          source,
          label: `הרצאה #${num}`,
          playlistIndex: Math.max(0, num - 1),
          rawItem: raw,
          playlistId,
          segmentIndexInTrack: segments.length,
        });
        if (seg) segments.push(seg);
      }
      continue;
    }

    // Default 1-based playlist numbering (chilag, malek, censor, marmor, dado, livio)
    const n = Number(raw);
    if (!Number.isNaN(n) && n >= 1) {
      const prefix = RECITATION_SOURCES.has(source) ? '#' : '#';
      const seg = makeSegment({
        unit,
        siblingUnits,
        source,
        label: `${prefix}${String(n).padStart(2, '0')}`,
        playlistIndex: n - 1,
        rawItem: raw,
        playlistId,
        segmentIndexInTrack: segments.length,
      });
      if (seg) segments.push(seg);
    }
  }

  return segments;
}

function cleanInstructorName(source: string, rawName?: string): string {
  if (source === 'marmor') return 'עופר מרמור';
  if (source === 'malek') return 'ד"ר עליזה מלק';
  if (source === 'nabwani') return "נג'יב נבוואני";
  if (source === 'chilag') return "פרופ' דוד צ'ילג";
  return rawName || SOURCE_LABELS_HE[source]?.defaultInstructor || source;
}

function cleanNoteText(rawNote: string | undefined): string {
  if (!rawNote) return '';
  return rawNote
    .replace(/חן מרמור/g, 'עופר מרמור')
    .replace(/אילנה מאלק/g, 'ד"ר עליזה מלק')
    .replace(/נימר נבואני/g, "נג'יב נבוואני");
}

export function resolveUnitVideoTracks(
  unit: EEAtomicUnit,
  moduleData: EEModule | undefined,
  verifiedPlaylists: Record<string, PlaylistMeta>,
  siblingUnits?: EEAtomicUnit[]
): ResolvedVideoTrack[] {
  const rawResources: UnitVideoResource[] = Array.isArray(unit.video_resources_json)
    ? unit.video_resources_json
    : [];

  const tracks: ResolvedVideoTrack[] = [];

  for (let idx = 0; idx < rawResources.length; idx++) {
    const res = rawResources[idx];
    const source = res.source || 'unknown';
    const meta = SOURCE_LABELS_HE[source] ?? {
      kind: LECTURE_SOURCES.has(source) ? 'lecture' : 'recitation',
      kindLabelHe: 'וידאו',
      defaultInstructor: res.instructor || source,
    };

    if (source === 'campus_il') {
      tracks.push({
        id: `${source}-${idx}`,
        source,
        kind: 'external',
        kindLabelHe: meta.kindLabelHe,
        instructor: res.instructor || meta.defaultInstructor,
        isPrimary: false,
        roleLabel: 'תרגול אינטראקטיבי (רשות)',
        pedagogicalNote: cleanNoteText(res.note) || 'תרגול אינטראקטיבי משלים בקמפוס IL.',
        clipStartSeconds: 0,
        clipEndSeconds: 0,
        clipDurationMinutes: 0,
        externalUrl:
          res.url || 'https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/',
        note: cleanNoteText(res.note),
        weeks: res.weeks,
        segments: [],
      });
      continue;
    }

    const playlistMeta = verifiedPlaylists[source];
    const playlistId = res.playlist_id || playlistMeta?.playlist_id;
    const playlistUrl =
      res.playlist_url ||
      playlistMeta?.url ||
      (playlistId ? `https://www.youtube.com/playlist?list=${playlistId}` : undefined);

    const segments = expandSegments(unit, siblingUnits, source, playlistId, res.items ?? []);
    const fallbackSeg =
      segments.length === 0
        ? makeSegment({
            unit,
            siblingUnits,
            source,
            label: 'שיעור #01',
            playlistIndex: 0,
            rawItem: 1,
            playlistId,
            segmentIndexInTrack: 0,
          })
        : null;

    const finalSegments = segments.length > 0 ? segments : fallbackSeg ? [fallbackSeg] : [];
    const leadSeg = finalSegments[0];
    const clipStartSeconds = leadSeg?.clipStartSeconds ?? 0;
    const clipEndSeconds = leadSeg?.clipEndSeconds ?? 780;
    const clipDurationMinutes = leadSeg?.clipDurationMinutes ?? 13;
    const cleanedNote = cleanNoteText(res.note);

    tracks.push({
      id: `${source}-${idx}`,
      source,
      kind: meta.kind,
      kindLabelHe:
        moduleData?.id === 'PHYS-08' && source === 'livio' ? 'הרצאה ראשית' : meta.kindLabelHe,
      instructor: cleanInstructorName(source, res.instructor || playlistMeta?.instructor),
      isPrimary: false, // Assigned cleanly after sorting below
      roleLabel: '',
      pedagogicalNote:
        cleanedNote ||
        `קטע ממוקד מתוך השיעור (דקות ${formatSecondsMMSS(clipStartSeconds)}–${formatSecondsMMSS(clipEndSeconds)}) בנושא: ${unit.title}.`,
      clipStartSeconds,
      clipEndSeconds,
      clipDurationMinutes,
      playlistId,
      playlistUrl,
      note: cleanedNote,
      segments: finalSegments,
    });
  }

  // Sort: primary lectures first, then recitations, then external Campus IL
  const order: Record<VideoTrackKind, number> = { lecture: 0, recitation: 1, external: 2 };
  const sorted = tracks.sort((a, b) => {
    if (moduleData?.id === 'PHYS-08') {
      if (a.source === 'livio') return -1;
      if (b.source === 'livio') return 1;
    }
    return order[a.kind] - order[b.kind];
  });

  // Assign crystal-clear primary vs optional role labels
  let assignedPrimary = false;
  for (const track of sorted) {
    if (track.kind === 'external') {
      track.isPrimary = false;
      track.roleLabel = 'תרגול אינטראקטיבי (רשות)';
      continue;
    }
    if (!assignedPrimary) {
      track.isPrimary = true;
      track.roleLabel = 'קטע הרצאה ממוקד (מומלץ)';
      assignedPrimary = true;
    } else {
      track.isPrimary = false;
      track.roleLabel =
        track.kind === 'recitation'
          ? 'תרגול מלווה (רשות)'
          : 'זווית נוספת לבחירה (רשות)';
    }
  }

  return sorted;
}

/** Alias exported for convenience & validation scripts */
export const resolveVideoSources = resolveUnitVideoTracks;

export interface DecodedVideoPointer {
  source: string;
  playlistId: string;
  playlistIndex: number;
  ytVideoId?: string;
}

/**
 * Encodes the currently active YouTube track & segment into `ee_user_state.video_id`.
 */
export function encodeVideoPointer(ptr: DecodedVideoPointer): string {
  return [ptr.source, ptr.playlistId, String(ptr.playlistIndex), ptr.ytVideoId ?? ''].join('|');
}

export function decodeVideoPointer(raw: string | null | undefined): DecodedVideoPointer | null {
  if (!raw) return null;
  const parts = raw.split('|');
  if (parts.length < 3) return null;
  const playlistIndex = Number(parts[2]);
  if (Number.isNaN(playlistIndex)) return null;
  return {
    source: parts[0],
    playlistId: parts[1],
    playlistIndex,
    ytVideoId: parts[3] || undefined,
  };
}

export function formatSecondsMMSS(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(totalSeconds || 0));
  const hours = Math.floor(safe / 3600);
  const mins = Math.floor((safe % 3600) / 60);
  const secs = safe % 60;
  if (hours > 0) {
    return `${hours}:${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
  }
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
}

export function parseMMSSInput(raw: string): number | null {
  const cleaned = raw.trim();
  if (!cleaned) return null;
  const parts = cleaned.split(':').map((p) => Number(p.trim()));
  if (parts.some((n) => Number.isNaN(n) || n < 0)) return null;
  if (parts.length === 1) return Math.floor(parts[0] * 60);
  if (parts.length === 2) return Math.floor(parts[0] * 60 + parts[1]);
  if (parts.length === 3) return Math.floor(parts[0] * 3600 + parts[1] * 60 + parts[2]);
  return null;
}
