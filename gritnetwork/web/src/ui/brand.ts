/** GritNetwork's app mark, the same artwork as the desktop icon, the splash and the favicon (assets/gritnetwork_logo.svg: a
 *  node with three arcs of traffic leaving it), drawn inline on the family's rounded tile so it paints with the first
 *  frame. Every id is namespaced per copy, so two marks on screen never share a gradient. The splash page
 *  (src-tauri/splash/index.html) carries the same markup with the prefix "splash-". */
export const MARK = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024"><defs><linearGradient id="{p}tile" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#252A26"/><stop offset="1" stop-color="#101211"/></linearGradient><linearGradient id="{p}rim" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#E9ECE7" stop-opacity=".22"/><stop offset=".45" stop-color="#E9ECE7" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity=".5"/></linearGradient><radialGradient id="{p}glow" cx=".5" cy=".5" r=".5"><stop offset="0" stop-color="#83A94B" stop-opacity=".28"/><stop offset="1" stop-color="#83A94B" stop-opacity="0"/></radialGradient></defs><rect x="64" y="64" width="896" height="896" rx="200" fill="url(#{p}tile)"/><rect x="66" y="66" width="892" height="892" rx="198" fill="none" stroke="url(#{p}rim)" stroke-width="4"/><circle cx="512" cy="512" r="330" fill="url(#{p}glow)"/><g id="{p}GLYPH"><path fill="#E9ECE7" transform="translate(302.5 687.2)" d="M36.4 0.0V-374.40000000000003H108.16L270.92 -124.80000000000001V-374.40000000000003H342.68V0.0H270.92L108.16 -249.60000000000002V0.0Z"/><path fill="#83A94B" d="M660 742 L742 660 L742 742 Z"/></g></svg>`;

let copies = 0;

export function brandMark(size: number, label = 'GritNetwork'): string {
  const p = `cv-mark${++copies}-`;
  return MARK.replace(/\{p\}/g, p).replace('<svg ', `<svg class="cv-mark" width="${size}" height="${size}" role="img" aria-label="${label}" `);
}
