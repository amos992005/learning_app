import type { EEAtomicUnit, EEModule, PlaylistMeta, UnitVideoResource } from '@/types/curriculum';

export type VideoTrackKind = 'lecture' | 'recitation' | 'external';

export interface ResolvedVideoSegment {
  label: string;
  playlistIndex: number; // 0-based YouTube playlist index
  rawItem: string | number;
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

const SOURCE_LABELS_HE: Record<string, { kind: VideoTrackKind; kindLabelHe: string; defaultInstructor: string }> = {
  chilag: { kind: 'lecture', kindLabelHe: 'הרצאה', defaultInstructor: "פרופ' דוד צילג" },
  malek: { kind: 'recitation', kindLabelHe: 'תרגול', defaultInstructor: 'אילנה מאלק' },
  censor: { kind: 'lecture', kindLabelHe: 'הרצאה', defaultInstructor: "פרופ' אביב צנזור" },
  marmor: { kind: 'recitation', kindLabelHe: 'תרגול', defaultInstructor: 'חן מרמור' },
  bar_yehuda: { kind: 'lecture', kindLabelHe: 'הרצאה', defaultInstructor: "פרופ' ראובן בר-יהודה" },
  nabwani: { kind: 'recitation', kindLabelHe: 'תרגול', defaultInstructor: 'נימר נבואני' },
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

function expandSegments(source: string, items: Array<number | string> = []): ResolvedVideoSegment[] {
  const segments: ResolvedVideoSegment[] = [];

  for (const raw of items) {
    if (source === 'nabwani') {
      if (typeof raw === 'string' && raw.toLowerCase() === 'intro') {
        segments.push({ label: 'מבוא (Intro)', playlistIndex: 0, rawItem: raw });
      } else {
        const n = Number(raw);
        if (!Number.isNaN(n)) {
          // Nabwani playlist has Intro at index 0, so Tutorial #n is at index n
          segments.push({ label: `תרגול #${n}`, playlistIndex: Math.max(0, n), rawItem: raw });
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
            segments.push({
              label: `יחידה ${ch1}.${s}`,
              playlistIndex: barYehudaUnitToIndex(ch1, s),
              rawItem: `${ch1}.${s}`,
            });
          }
          continue;
        }
      }
      const singleMatch = str.match(/^(\d+)\.(\d+)$/);
      if (singleMatch) {
        const ch = Number(singleMatch[1]);
        const s = Number(singleMatch[2]);
        segments.push({
          label: `יחידה ${ch}.${s}`,
          playlistIndex: barYehudaUnitToIndex(ch, s),
          rawItem: str,
        });
        continue;
      }
      const num = Number(str);
      if (!Number.isNaN(num)) {
        segments.push({
          label: `הרצאה #${num}`,
          playlistIndex: Math.max(0, num - 1),
          rawItem: raw,
        });
      }
      continue;
    }

    // Default 1-based playlist numbering (chilag, malek, censor, marmor, dado, livio)
    const n = Number(raw);
    if (!Number.isNaN(n) && n >= 1) {
      const prefix = RECITATION_SOURCES.has(source) ? '#' : '#';
      segments.push({
        label: `${prefix}${String(n).padStart(2, '0')}`,
        playlistIndex: n - 1,
        rawItem: raw,
      });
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

    const segments = expandSegments(source, res.items ?? []);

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
      segments:
        segments.length > 0
          ? segments
          : [{ label: 'פלייליסט מלא', playlistIndex: 0, rawItem: 1 }],
    });
  }

  // Sort: primary lectures first, then recitations, then external Campus IL
  const order: Record<VideoTrackKind, number> = { lecture: 0, recitation: 1, external: 2 };
  // Special case: PHYS-08 has Livio as primary
  return tracks.sort((a, b) => {
    if (moduleData?.id === 'PHYS-08') {
      if (a.source === 'livio') return -1;
      if (b.source === 'livio') return 1;
    }
    return order[a.kind] - order[b.kind];
  });
}

export interface DecodedVideoPointer {
  source: string;
  playlistId: string;
  playlistIndex: number;
  ytVideoId?: string;
}

/**
 * Encodes the currently active YouTube playlist track & item index into `ee_user_state.video_id`.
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
