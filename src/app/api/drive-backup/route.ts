import fs from 'node:fs/promises';
import path from 'node:path';
import { NextResponse } from 'next/server';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';
import { getSupabaseClient } from '@/lib/supabase/client';
import { compileNotebookAndProgressMarkdown } from '@/lib/backup/notebookCompiler';
import type { EESubmission, EEUnitProgress, EEUserState } from '@/types/curriculum';

export const runtime = 'nodejs';
export const dynamic = 'force-dynamic';

const DRIVE_HUB_FOLDER_ID = '12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3';
const DRIVE_HUB_FOLDER_URL = `https://drive.google.com/drive/folders/${DRIVE_HUB_FOLDER_ID}`;

interface DriveBackupRequest {
  userState?: EEUserState;
  progressMap?: Record<string, EEUnitProgress>;
  submissions?: EESubmission[];
}

async function uploadToGoogleDriveDirect(params: {
  accessToken: string;
  folderId: string;
  filename: string;
  markdown: string;
}): Promise<{ ok: boolean; fileId?: string; webViewLink?: string; error?: string }> {
  const { accessToken, folderId, filename, markdown } = params;
  try {
    // Check if file already exists in folder to update in-place instead of duplicating
    const query = encodeURIComponent(
      `name='${filename.replace(/'/g, "\\'")}' and '${folderId}' in parents and trashed=false`
    );
    const searchRes = await fetch(
      `https://www.googleapis.com/drive/v3/files?q=${query}&fields=files(id,name,webViewLink)`,
      {
        headers: { Authorization: `Bearer ${accessToken}` },
      }
    );

    let existingFileId: string | null = null;
    if (searchRes.ok) {
      const searchJson = (await searchRes.json()) as {
        files?: Array<{ id: string; webViewLink?: string }>;
      };
      existingFileId = searchJson.files?.[0]?.id ?? null;
    }

    if (existingFileId) {
      const updateRes = await fetch(
        `https://www.googleapis.com/upload/drive/v3/files/${existingFileId}?uploadType=media&fields=id,webViewLink`,
        {
          method: 'PATCH',
          headers: {
            Authorization: `Bearer ${accessToken}`,
            'Content-Type': 'text/markdown; charset=UTF-8',
          },
          body: markdown,
        }
      );
      if (!updateRes.ok) {
        return { ok: false, error: `Drive PATCH failed (${updateRes.status})` };
      }
      const updated = (await updateRes.json()) as { id: string; webViewLink?: string };
      return {
        ok: true,
        fileId: updated.id,
        webViewLink:
          updated.webViewLink || `https://drive.google.com/file/d/${updated.id}/view`,
      };
    }

    // Create new file via multipart upload
    const boundary = `ee_prep_boundary_${Date.now()}`;
    const metadata = JSON.stringify({
      name: filename,
      mimeType: 'text/markdown',
      parents: [folderId],
    });
    const multipartBody = [
      `--${boundary}`,
      'Content-Type: application/json; charset=UTF-8',
      '',
      metadata,
      `--${boundary}`,
      'Content-Type: text/markdown; charset=UTF-8',
      '',
      markdown,
      `--${boundary}--`,
      '',
    ].join('\r\n');

    const createRes = await fetch(
      'https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart&fields=id,webViewLink',
      {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${accessToken}`,
          'Content-Type': `multipart/related; boundary=${boundary}`,
        },
        body: multipartBody,
      }
    );
    if (!createRes.ok) {
      return { ok: false, error: `Drive POST failed (${createRes.status})` };
    }
    const created = (await createRes.json()) as { id: string; webViewLink?: string };
    return {
      ok: true,
      fileId: created.id,
      webViewLink:
        created.webViewLink || `https://drive.google.com/file/d/${created.id}/view`,
    };
  } catch (err) {
    return {
      ok: false,
      error: err instanceof Error ? err.message : 'Google Drive upload error',
    };
  }
}

export async function POST(request: Request) {
  try {
    const dataset = loadLocalCurriculumLock();
    let body: DriveBackupRequest = {};
    try {
      body = (await request.json()) as DriveBackupRequest;
    } catch {
      body = {};
    }

    let userState: EEUserState = body.userState ?? dataset.defaultUserState;
    let progressMap: Record<string, EEUnitProgress> = body.progressMap ?? {};
    let submissions: EESubmission[] = body.submissions ?? [];

    // If caller didn't supply live state, hydrate directly from Supabase ee_* tables
    if (!body.progressMap || !body.submissions) {
      const supabase = getSupabaseClient();
      if (supabase) {
        const [stateRes, progRes, subRes] = await Promise.all([
          supabase.from('ee_user_state').select('*').eq('user_key', 'default_learner').maybeSingle(),
          supabase.from('ee_unit_progress').select('*').eq('user_key', 'default_learner'),
          supabase
            .from('ee_submissions')
            .select('*')
            .eq('user_key', 'default_learner')
            .order('created_at', { ascending: false })
            .limit(100),
        ]);
        if (!stateRes.error && stateRes.data && !body.userState) {
          userState = stateRes.data as EEUserState;
        }
        if (!progRes.error && progRes.data && !body.progressMap) {
          const map: Record<string, EEUnitProgress> = {};
          for (const row of progRes.data as EEUnitProgress[]) {
            map[row.atomic_unit_id] = row;
          }
          progressMap = map;
        }
        if (!subRes.error && subRes.data && !body.submissions) {
          submissions = subRes.data as EESubmission[];
        }
      }
    }

    const compiled = compileNotebookAndProgressMarkdown({
      dataset,
      userState,
      progressMap,
      submissions,
    });

    // Persist local snapshot in workspace/backups/
    let localSnapshotPath: string | null = null;
    try {
      const backupsDir = path.join(process.cwd(), 'backups');
      await fs.mkdir(backupsDir, { recursive: true });
      const targetPath = path.join(backupsDir, compiled.filename);
      await fs.writeFile(targetPath, compiled.markdown, 'utf-8');
      localSnapshotPath = `backups/${compiled.filename}`;
    } catch {
      localSnapshotPath = null;
    }

    // Attempt direct Google Drive upload if server OAuth access token is configured
    const driveToken = process.env.GOOGLE_DRIVE_ACCESS_TOKEN?.trim();
    const targetFolderId =
      dataset.googleDriveFolders?.root?.id || DRIVE_HUB_FOLDER_ID;
    const targetFolderUrl =
      dataset.googleDriveFolders?.root?.url || DRIVE_HUB_FOLDER_URL;

    let driveSyncMode: 'direct_drive_api' | 'download_and_hub_link' =
      'download_and_hub_link';
    let driveFileUrl: string | null = null;
    let driveFileId: string | null = null;
    let driveNoticeHe =
      'קובץ המחברת ודוח השליטה נוצר, נשמר מקומית ב-backups/ והורד למחשבך. ניתן לגרור או להעלות אותו בלחיצה לתיקיית Technion_EE_Prep_Hub ב-Google Drive.';

    if (driveToken) {
      const uploadRes = await uploadToGoogleDriveDirect({
        accessToken: driveToken,
        folderId: targetFolderId,
        filename: compiled.filename,
        markdown: compiled.markdown,
      });
      if (uploadRes.ok) {
        driveSyncMode = 'direct_drive_api';
        driveFileId = uploadRes.fileId ?? null;
        driveFileUrl = uploadRes.webViewLink ?? targetFolderUrl;
        driveNoticeHe =
          'הגיבוי הועלה ועודכן ישירות בתיקיית Technion_EE_Prep_Hub ב-Google Drive בהצלחה!';
      } else {
        driveNoticeHe = `הגיבוי נשמר מקומית והורד למחשבך (העלאה אוטומטית ל-Drive דורשת חידוש טוקן OAuth: ${uploadRes.error}).`;
      }
    }

    return NextResponse.json({
      ok: true,
      filename: compiled.filename,
      markdown: compiled.markdown,
      stats: compiled.stats,
      localSnapshotPath,
      driveSyncMode,
      driveFolderId: targetFolderId,
      driveFolderUrl: targetFolderUrl,
      driveFileId,
      driveFileUrl,
      noticeHe: driveNoticeHe,
    });
  } catch (err) {
    return NextResponse.json(
      {
        ok: false,
        error:
          err instanceof Error
            ? err.message
            : 'שגיאה ביצירת גיבוי המחברות וההתקדמות',
      },
      { status: 500 }
    );
  }
}
