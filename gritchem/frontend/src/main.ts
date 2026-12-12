import './ui/boot-scale';
import { initLanguage } from './i18n';
import { loadWindowKey } from './io/window-key';

void loadWindowKey()
  .catch(() => undefined)
  .then(() => initLanguage())
  .catch(() => undefined)
  .then(() => import('./app'))
  .then((m) => { m.startApp(); })
  .catch((e: unknown) => {
    console.error('[gritchem] the window failed to start', e);
    document.body.classList.add('app-ready');
  });
