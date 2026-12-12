import { describe, expect, it } from 'vitest';
import { jsonLegacy, moveLegacy, readSeen, readState, type DockStore } from '../src/dock/state';

function store(init: Record<string, string> = {}): DockStore & { data: Map<string, string> } {
  const data = new Map(Object.entries(init));
  return { data, getItem: (k) => data.get(k) ?? null, setItem: (k, v) => { data.set(k, v); }, removeItem: (k) => { data.delete(k); } };
}

const sizes = { h: 280, w: 440 };

describe('dock state', () => {
  it('moves the old terminal key into the dock key once and removes it', () => {
    const s = store({ 'gritphoto.terminal': JSON.stringify({ open: true, h: 300 }) });
    expect(moveLegacy(s, 'gritphoto.agentDock', ['gritphoto.terminal'], sizes)).toBe(true);
    expect(s.data.has('gritphoto.terminal')).toBe(false);
    expect(JSON.parse(s.data.get('gritphoto.agentDock') ?? '')).toEqual({ open: true, side: 'bottom', h: 300, w: 440, tab: '' });
    s.data.set('gritphoto.terminal', JSON.stringify({ open: false, h: 150 }));
    expect(moveLegacy(s, 'gritphoto.agentDock', ['gritphoto.terminal'], sizes)).toBe(false);
    expect(readState(s, 'gritphoto.agentDock', ['gritphoto.terminal'], sizes).h).toBe(300);
  });

  it('keeps height and width apart and reads the side', () => {
    const s = store({ 'gritphoto.agentDock': JSON.stringify({ open: true, side: 'right', h: 222, w: 512, tab: 'chat' }) });
    expect(readState(s, 'gritphoto.agentDock', [], sizes)).toEqual({ open: true, side: 'right', h: 222, w: 512, tab: 'chat' });
  });

  it('falls back to closed at the bottom with the default sizes', () => {
    const s = store({ 'gritphoto.agentDock': '{not json' });
    expect(readState(s, 'gritphoto.agentDock', [], sizes)).toEqual({ open: false, side: 'bottom', h: 280, w: 440, tab: '' });
    expect(moveLegacy(store(), 'gritphoto.agentDock', ['gritphoto.terminal'], sizes)).toBe(false);
  });

  it('reads the guide as seen only when the stored state says so', () => {
    expect(readSeen(store(), 'gritphoto.agentDock')).toBe(false);
    expect(readSeen(store({ 'gritphoto.agentDock': JSON.stringify({ open: true, seen: true }) }), 'gritphoto.agentDock')).toBe(true);
    expect(readSeen(store({ 'gritphoto.agentDock': '{not json' }), 'gritphoto.agentDock')).toBe(false);
  });

  it('moves an old key that holds a bare number through the reader the app supplies', () => {
    const s = store({ 'app.h': '312' });
    const legacy = { keys: ['app.h'], read: (from: DockStore) => { const h = Number(from.getItem('app.h')); return h > 0 ? { h } : null; } };
    expect(moveLegacy(s, 'app.dock', legacy, sizes)).toBe(true);
    expect(s.data.has('app.h')).toBe(false);
    expect(JSON.parse(s.data.get('app.dock') ?? '')).toEqual({ open: false, side: 'bottom', h: 312, w: 440, tab: '' });
    expect(readState(store({ 'app.h': '312' }), 'app.dock', undefined, sizes).h).toBe(280);
  });

  it('a moved layout is seen only when the reader says so', () => {
    const said = store({ 'app.h': '312' });
    expect(moveLegacy(said, 'app.dock', { keys: ['app.h'], read: () => ({ h: 312, seen: true }) }, sizes)).toBe(true);
    expect(readSeen(said, 'app.dock')).toBe(true);
    const old = store({ 'gritphoto.terminal': JSON.stringify({ open: true, h: 300, seen: true }) });
    expect(moveLegacy(old, 'gritphoto.agentDock', ['gritphoto.terminal'], sizes)).toBe(true);
    expect(readSeen(old, 'gritphoto.agentDock')).toBe(false);
    const flagged = store({ 'gritphoto.terminal': JSON.stringify({ open: true, h: 300 }) });
    expect(moveLegacy(flagged, 'gritphoto.agentDock', jsonLegacy(['gritphoto.terminal'], true), sizes)).toBe(true);
    expect(JSON.parse(flagged.data.get('gritphoto.agentDock') ?? '')).toEqual({ open: true, side: 'bottom', h: 300, w: 440, tab: '', seen: true });
  });
});
