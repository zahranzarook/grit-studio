export const HOSTS: Record<string, string> = {
  gritphoto: "2.1.0",
  gritcut: "2.14.0",
  gritaudio: "2.24.0",
  gritpdf: "0.59.0",
  gritslides: "0.32.0",
  gritraw: "0.50.0",
  formmd: "0.50.0",
  gritencode: "0.7.0",
  gritfx: "0.54.0",
  gritconnect: "0.9.0",
  gritdock: "0.15.0",
  gritskills: "0.9.0",
  gritstudio: "0.63.0",
};

export const EXT_PRODUCTS = Object.keys(HOSTS);

const CATALOGUE: Record<string, string> = { gritstudio: "gritstudio", gritslides: "formslide" };

export function catalogueId(product: string): string {
  return CATALOGUE[product] ?? product;
}

export function contractId(id: string): string {
  return Object.entries(CATALOGUE).find(([, ours]) => ours === id)?.[0] ?? id;
}

export const MAKER = "formext";
export const MAKER_PAGE = "https://grittech.io/products/grit-studio/gritplugins/";
