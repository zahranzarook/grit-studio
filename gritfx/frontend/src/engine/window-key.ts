const HEADER = 'X-GritFX-Window-Key';
const STORE = 'gritfx-window-key';

let key = '';

function remembered(): string {
  try {
    return sessionStorage.getItem(STORE) ?? '';
  } catch {
    return '';
  }
}

function remember(value: string): void {
  try {
    sessionStorage.setItem(STORE, value);
  } catch {
    return;
  }
}

async function stillWorks(): Promise<boolean> {
  try {
    const res = await fetch('/api/window/check', { method: 'POST', headers: { 'x-gritfx-local': '1', [HEADER]: key } });
    return res.ok;
  } catch {
    return false;
  }
}

export async function loadWindowKey(): Promise<void> {
  const holder = window as unknown as { __GRITFX_WINDOW_KEY?: unknown };
  const given = holder.__GRITFX_WINDOW_KEY;
  delete holder.__GRITFX_WINDOW_KEY;
  if (typeof given === 'string' && given) {
    key = given;
    return;
  }
  key = remembered();
  if (key && (await stillWorks())) return;
  key = '';
  try {
    const res = await fetch('/api/window/key', { method: 'POST', headers: { 'x-gritfx-local': '1' } });
    const body = res.ok ? ((await res.json()) as { key?: unknown }) : {};
    if (typeof body.key === 'string' && body.key) {
      key = body.key;
      remember(key);
      return;
    }
  } catch {
    key = '';
  }
  key = remembered();
}

export const windowKey = (): string => key;

export const keyHeaders = (): Record<string, string> => (key ? { [HEADER]: key } : {});
