const { chromium } = require('playwright');
const fs = require('fs');
(async () => {
  const [svgPath, out, size] = [process.argv[2], process.argv[3], +(process.argv[4] || 1024)];
  const svg = fs.readFileSync(svgPath, 'utf8');
  const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: size, height: size } });
  await p.setContent(`<html><body style="margin:0;background:transparent">${svg.replace('<svg ', `<svg width="${size}" height="${size}" `)}</body></html>`);
  await p.screenshot({ path: out, omitBackground: true, clip: { x: 0, y: 0, width: size, height: size } });
  await b.close();
})();
