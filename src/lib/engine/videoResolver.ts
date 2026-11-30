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
  embedUrl: string; // https://www.youtube.com/embed/${videoId}?playsinline=1&rel=0
  watchUrl: string; // https://www.youtube.com/watch?v=${videoId}&list=${playlistId}
}

export interface ResolvedVideoTrack {
  id: string;
  source: string;
  kind: VideoTrackKind;
  kindLabelHe: string;
  instructor: string;
  playlistId?: string;
  playlistUrl?: string;
  externalUrl?: string;
  note?: string;
  weeks?: number[];
  segments: ResolvedVideoSegment[];
}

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
 */
export function buildDirectEmbedUrl(videoId: string, startSeconds = 0): string {
  const safeStart = Math.max(0, Math.floor(startSeconds || 0));
  const base = `https://www.youtube.com/embed/${videoId}?playsinline=1&rel=0`;
  return safeStart > 0 ? `${base}&start=${safeStart}` : base;
}

/**
 * Build a direct YouTube watch URL pointing to the exact video within its playlist
 * (and optional timestamp) so mobile & desktop open the exact lesson immediately.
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

function makeSegment(
  label: string,
  playlistIndex: number,
  rawItem: string | number,
  playlistId: string | undefined,
  explicitVideoId?: string
): ResolvedVideoSegment | null {
  const videoId =
    explicitVideoId || (playlistId ? getDirectVideoId(playlistId, playlistIndex) : undefined);
  if (!videoId) return null;

  return {
    label,
    playlistIndex,
    rawItem,
    videoId,
    embedUrl: buildDirectEmbedUrl(videoId),
    watchUrl: buildDirectWatchUrl(videoId, playlistId),
  };
}

function expandSegments(
  source: string,
  playlistId: string | undefined,
  items: Array<number | string> = []
): ResolvedVideoSegment[] {
  const segments: ResolvedVideoSegment[] = [];

  for (const raw of items) {
    if (source === 'nabwani') {
      if (typeof raw === 'string' && raw.toLowerCase() === 'intro') {
        const seg = makeSegment('מבוא (Intro)', 0, raw, playlistId);
        if (seg) segments.push(seg);
      } else {
        const n = Number(raw);
        if (!Number.isNaN(n)) {
          // Nabwani playlist has Intro at index 0, so Tutorial #n is at index n
          const seg = makeSegment(`תרגול #${n}`, Math.max(0, n), raw, playlistId);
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
            const seg = makeSegment(
              `יחידה ${chapterKey}`,
              barYehudaUnitToIndex(ch1, s),
              chapterKey,
              playlistId,
              getBarYehudaVideoId(chapterKey)
            );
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
        const seg = makeSegment(
          `יחידה ${chapterKey}`,
          barYehudaUnitToIndex(ch, s),
          str,
          playlistId,
          getBarYehudaVideoId(chapterKey)
        );
        if (seg) segments.push(seg);
        continue;
      }
      const num = Number(str);
      if (!Number.isNaN(num)) {
        const seg = makeSegment(`הרצאה #${num}`, Math.max(0, num - 1), raw, playlistId);
        if (seg) segments.push(seg);
      }
      continue;
    }

    // Default 1-based playlist numbering (chilag, malek, censor, marmor, dado, livio)
    const n = Number(raw);
    if (!Number.isNaN(n) && n >= 1) {
      const prefix = RECITATION_SOURCES.has(source) ? '#' : '#';
      const seg = makeSegment(
        `${prefix}${String(n).padStart(2, '0')}`,
        n - 1,
        raw,
        playlistId
      );
      if (seg) segments.push(seg);
    }
  }

  return segments;
}

export function resolveUnitVideoTracks(
  unit: EEAtomicUnit,
  moduleData: EEModule | undefined,
  verifiedPlaylists: Record<string, PlaylistMeta>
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
        externalUrl:
          res.url || 'https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/',
        note: res.note,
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

    const segments = expandSegments(source, playlistId, res.items ?? []);
    const fallbackSeg =
      segments.length === 0 ? makeSegment('שיעור #01', 0, 1, playlistId) : null;

    tracks.push({
      id: `${source}-${idx}`,
      source,
      kind: meta.kind,
      kindLabelHe:
        moduleData?.id === 'PHYS-08' && source === 'livio' ? 'הרצאה ראשית' : meta.kindLabelHe,
      instructor: res.instructor || playlistMeta?.instructor || meta.defaultInstructor,
      playlistId,
      playlistUrl,
      note: res.note,
      segments: segments.length > 0 ? segments : fallbackSeg ? [fallbackSeg] : [],
    });
  }

  // Sort: primary lectures first, then recitations, then external Campus IL
  const order: Record<VideoTrackKind, number> = { lecture: 0, recitation: 1, external: 2 };
  return tracks.sort((a, b) => {
    if (moduleData?.id === 'PHYS-08') {
      if (a.source === 'livio') return -1;
      if (b.source === 'livio') return 1;
    }
    return order[a.kind] - order[b.kind];
  });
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
