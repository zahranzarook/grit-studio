import type { AppSim } from './types';
import gritphoto from './apps/gritphoto';
import gritcut from './apps/gritcut';
import gritaudio from './apps/gritaudio';
import gritpdf from './apps/gritpdf';
import gritslides from './apps/gritslides';
import gritraw from './apps/gritraw';
import formmd from './apps/formmd';
import gritencode from './apps/gritencode';
import gritfx from './apps/gritfx';
import gritconnect from './apps/gritconnect';
import gritdock from './apps/gritdock';
import gritskills from './apps/gritskills';

export type { AppSim } from './types';
export { SimHost } from './host';
export type { LogEntry, SimUI } from './host';
export { sampleFile, accepts } from './samples';
export type { SimFile } from './samples';

export const SIMS: Record<string, AppSim> = { gritphoto, gritcut, gritaudio, gritpdf, gritslides, gritraw, formmd, gritencode, gritfx, gritconnect, gritdock, gritskills };

export function simFor(product: string): AppSim | null {
  return SIMS[product] ?? null;
}

export { tokensFor } from './tokens';
