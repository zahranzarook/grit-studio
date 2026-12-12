import { compact, GRITMEMORY_OPEN, gritmemoryState, type GritMemoryPhase } from '../io/gritmemory';
import { sessionsClient } from '../io/sessions';
import { q, setClass, setText, setTitle } from './dom';
import { workspace } from './workspace-store';
import { onLanguage, t } from './i18n';

const LABEL: Record<GritMemoryPhase, string> = {
  unknown: 'gritmemory',
  unreachable: 'gritmemory offline',
  missing: 'gritmemory not installed',
  off: 'gritmemory off',
  starting: 'gritmemory starting',
  running: 'gritmemory running',
};

export class GritMemoryStatusItem {
  private readonly label: HTMLElement;
  private frame = 0;

  constructor(private readonly button: HTMLElement, private readonly saved: HTMLElement) {
    this.label = q(button, '.cv-st-fs-t');
    button.addEventListener('click', () => { window.dispatchEvent(new CustomEvent(GRITMEMORY_OPEN)); });
    gritmemoryState.on('status', () => this.schedule());
    gritmemoryState.on('active', () => this.schedule());
    sessionsClient.on('sessions', () => this.schedule());
    workspace.on('workspace', () => this.schedule());
    onLanguage(() => this.schedule());
    this.paint();
  }

  private schedule(): void {
    if (this.frame) return;
    this.frame = requestAnimationFrame(() => { this.frame = 0; this.paint(); });
  }

  private paint(): void {
    const on = gritmemoryState.isEnabled;
    const phase: GritMemoryPhase = gritmemoryState.phase;
    const s = gritmemoryState.status;
    const key = on ? phase : 'off';
    if (this.button.dataset.phase !== key) this.button.dataset.phase = key;
    setText(this.label, on ? t(LABEL[phase]) : t('gritmemory disabled'));
    const tip: string[] = [];
    if (!on) tip.push(t('gritmemory is turned off in Preferences.'));
    else if (s) {
      if (s.running) tip.push(`${t('Version')} ${s.version ?? '?'}${s.port ? ` · ${t('port')} ${s.port}` : ''}${s.pid ? ` · pid ${s.pid}` : ''}`);
      tip.push(`${s.corpora.length} ${t(s.corpora.length === 1 ? 'corpus' : 'corpora')}${s.workspaceCorpus ? ` · ${s.workspaceCorpus}` : ''}`);
      if (workspace.workspace && s.installed && !s.workspaceCorpus) tip.push(t('This workspace is not indexed, so no gates run here. Open the panel and choose Index this workspace.'));
      if (s.note) tip.push(s.note);
    } else if (gritmemoryState.problem) tip.push(gritmemoryState.problem);
    tip.push(t('Open the gritmemory panel'));
    setTitle(this.button, tip.join('\n'));

    const showSaved = on && (phase === 'running' || phase === 'off' || phase === 'starting');
    setClass(this.saved, 'is-idle', !showSaved);
    const total = sessionsClient.tokensSavedTotal();
    const id = gritmemoryState.activeSession;
    const mine = id ? sessionsClient.get(id)?.tokensSaved ?? 0 : null;
    setClass(this.saved, 'is-zero', total === 0 && !mine);
    setText(this.saved, showSaved ? (mine === null ? `${t('Saved')} ${compact(total)}` : `${t('Saved')} ${compact(mine)} / ${compact(total)}`) : '');
    setTitle(this.saved, showSaved ? `${t('Tokens not spent because an agent reused a slot instead of writing the code again.')}\n${mine === null ? '' : `${t('This session')}: ${mine.toLocaleString()}\n`}${t('All sessions')}: ${total.toLocaleString()}` : '');
  }
}
