export const APP_ID = 'gritrender';
export const APP_NAME = 'GritRender';
export const APP_IDENTIFIER = 'io.grittech.gritrender';
export const PROJECT_EXTENSION = '.fshot';

export const BRAND_IMAGE = '/gritrender-icon.png';

export function brandMark(size: number, label = APP_NAME): string {
  return `<img class="fsh-mark" src="${BRAND_IMAGE}" width="${size}" height="${size}" alt="${label}" decoding="sync" draggable="false">`;
}
