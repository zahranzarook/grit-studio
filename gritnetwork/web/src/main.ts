import { h } from './dom.ts';
import { boot as bootSession, claimWindow } from './session.ts';
import { Store } from './state.ts';
import { startApp } from './ui/app.ts';
import { revealApp } from './ui/dom';
import { startLanguage, t } from './ui/i18n';
import { applyTheme } from './ui/themes';
import { bootScale } from './ui/ui-scale';

bootScale();

/** No session: the page was opened without this run's token. The views never mount; the note says where the address is. */
function lostSession(): void {
  const root = document.getElementById('app');
  const code: Record<string, string> = { '{serve}': 'gritnetwork serve', '{open}': 'gritnetwork open' };
  const text = t('This GritNetwork page has no session. Open GritNetwork from the address printed by {serve}, or run {open}.');
  root?.replaceChildren(
    h('div', { class: 'session-lost', role: 'alert' },
      h('h1', {}, t('No session')),
      h('p', {}, ...text.split(/(\{serve\}|\{open\})/).map((part) => (code[part] ? h('code', {}, code[part]) : part)))),
  );
  revealApp();
}

// The theme first (the boot script painted the surfaces; this re-applies the same values and owns later changes),
// then the language table, then the window, built once.
applyTheme();
void startLanguage().then(async () => {
  if (!bootSession()) { lostSession(); return; }
  const isWindow = await claimWindow();
  const store = new Store();
  startApp(store, lostSession);
  if (!isWindow) store.update({ notice: t('This page is not the GritNetwork window for this run, so it can read but cannot answer agents, change settings or open terminals. Use the GritNetwork app, or the address gritnetwork serve printed.') });
});
