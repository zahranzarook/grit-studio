const MARK = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024"><defs><linearGradient id="{p}tile" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#252A26"/><stop offset="1" stop-color="#101211"/></linearGradient><linearGradient id="{p}rim" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#E9ECE7" stop-opacity=".22"/><stop offset=".45" stop-color="#E9ECE7" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity=".5"/></linearGradient><radialGradient id="{p}glow" cx=".5" cy=".5" r=".5"><stop offset="0" stop-color="#83A94B" stop-opacity=".28"/><stop offset="1" stop-color="#83A94B" stop-opacity="0"/></radialGradient></defs><rect x="64" y="64" width="896" height="896" rx="200" fill="url(#{p}tile)"/><rect x="66" y="66" width="892" height="892" rx="198" fill="none" stroke="url(#{p}rim)" stroke-width="4"/><circle cx="512" cy="512" r="330" fill="url(#{p}glow)"/><g id="{p}GLYPH"><path fill="#E9ECE7" transform="translate(234.9 687.2)" d="M114.92 0.0 5.2 -374.40000000000003H79.56L149.76 -117.0L219.96 -373.88L294.32 -374.40000000000003L364.52000000000004 -117.0L434.72 -374.40000000000003H509.08000000000004L399.36 0.0H329.68L257.14 -252.72L184.6 0.0Z"/><path fill="#83A94B" d="M660 742 L742 660 L742 742 Z"/></g></svg>`;

let copies = 0;

export function brandMark(size: number, label = 'gritwriter'): string {
  const p = `ft-mark${++copies}-`;
  return MARK.replace(/\{p\}/g, p).replace('<svg ', `<svg class="ft-mark" width="${size}" height="${size}" role="img" aria-label="${label}" `);
}
