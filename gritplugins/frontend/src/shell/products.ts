import { icon } from './icons';

export interface Product { id: string; name: string; repo: string; glyph: string; host: boolean; blurb: string }

export const PRODUCTS: Product[] = [
  { id: 'gritphoto', name: 'GritPhoto', repo: 'gritphoto', glyph: 'image', host: true, blurb: 'Layered image editor' },
  { id: 'gritcut', name: 'GritCut', repo: 'gritcut', glyph: 'film', host: true, blurb: 'Video editor' },
  { id: 'gritaudio', name: 'GritAudio', repo: 'gritaudio', glyph: 'wave', host: true, blurb: 'Audio editor' },
  { id: 'gritpdf', name: 'GritPDF', repo: 'gritpdf', glyph: 'pdf', host: true, blurb: 'PDF editor' },
  { id: 'gritslides', name: 'GritSlides', repo: 'gritslides', glyph: 'slides', host: true, blurb: 'Slide decks' },
  { id: 'gritraw', name: 'GritRaw', repo: 'gritraw', glyph: 'pen', host: true, blurb: 'Writing studio' },
  { id: 'formmd', name: 'GritSpace', repo: 'GritSpace', glyph: 'markdown', host: true, blurb: 'Markdown editor' },
  { id: 'gritencode', name: 'GritEncode', repo: 'gritencode', glyph: 'transcode', host: true, blurb: 'Media encoder' },
  { id: 'gritfx', name: 'GritFX', repo: 'gritfx', glyph: 'sparkles', host: true, blurb: 'Visual effects' },
  { id: 'gritconnect', name: 'GritConnect', repo: 'GritConnect', glyph: 'nodes', host: true, blurb: 'MCP server manager' },
  { id: 'gritdock', name: 'GritDock', repo: 'gritdock', glyph: 'tray', host: true, blurb: 'Menu bar tray' },
  { id: 'gritskills', name: 'GritSkills', repo: 'gritskills', glyph: 'star', host: true, blurb: 'Agent skills' },
  { id: 'gritstudio', name: 'Grit Studio', repo: 'gritstudio', glyph: 'hub', host: false, blurb: 'The Form hub' },
];

export const HOSTS = PRODUCTS.filter((p) => p.host);

export function product(id: string): Product | undefined {
  return PRODUCTS.find((p) => p.id === id);
}

export function productName(id: string): string {
  return product(id)?.name ?? id;
}

const ART = import.meta.glob<string>('../assets/icons/*.webp', { eager: true, query: '?url', import: 'default' });

export function appArt(id: string): string {
  const dark = ART[`../assets/icons/${id}.webp`];
  const light = ART[`../assets/icons/${id}-light.webp`];
  if (!dark || !light) return '';
  return `<img class="art art-dark" src="${dark}" alt="" width="128" height="128" draggable="false" /><img class="art art-light" src="${light}" alt="" width="128" height="128" draggable="false" />`;
}

export function appIcon(id: string, large = false): string {
  const p = product(id);
  const art = appArt(id);
  return `<span class="app-icon${large ? ' lg' : ''}${art ? ' has-art' : ''}" data-product="${id}" title="${p?.name ?? id}">${art || icon(p?.glyph ?? 'puzzle')}</span>`;
}
