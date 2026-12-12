import { runCommand } from './run';

type Holder = { __gritavatarOpen?: string[]; gritavatarOpenProjects?: () => void };

const holder = window as unknown as Holder;
let busy: Promise<void> = Promise.resolve();

holder.gritavatarOpenProjects = (): void => {
  const waiting = holder.__gritavatarOpen ?? [];
  holder.__gritavatarOpen = [];
  const last = waiting.filter((p) => typeof p === 'string' && p.toLowerCase().endsWith('.fav')).pop();
  if (!last) return;
  busy = busy.then(async () => { await runCommand('project.open', { path: last }); });
};

if (holder.__gritavatarOpen?.length) holder.gritavatarOpenProjects();

/** What a file dropped on the window does, by its kind: open a project or a character, rig a drawing, import a take. */
const DROPS: Array<[RegExp, string]> = [[/\.fav$/i, 'project.open'], [/\.clm$/i, 'character.open'], [/\.(fvd|fmv)$/i, 'rig.gritphoto'], [/\.psd$/i, 'rig.psd'], [/\.wav$/i, 'take.import']];

export function openDropped(paths: string[]): void {
  for (const path of paths) {
    const hit = DROPS.find(([rx]) => rx.test(path));
    if (hit) busy = busy.then(async () => { await runCommand(hit[1], { path }); });
  }
}

if ('__TAURI_INTERNALS__' in window) {
  void import('@tauri-apps/api/webview').then(({ getCurrentWebview }) => getCurrentWebview().onDragDropEvent((e) => {
    if (e.payload.type === 'drop') openDropped(e.payload.paths);
  })).catch(() => undefined);
}
