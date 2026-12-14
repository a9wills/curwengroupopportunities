import { chromium } from 'playwright';
import { pathToFileURL } from 'node:url';
import path from 'node:path';
import assert from 'node:assert/strict';

const browser = await chromium.launch();
const file = pathToFileURL(path.resolve('properties/whitstableRoad.html')).href;
const issues = [];
try {
  const page = await browser.newPage();
  page.on('pageerror', error => issues.push(error.message));
  await page.setViewportSize({ width:1440, height:1000 });
  await page.goto(file, { waitUntil:'networkidle' });
  assert.equal(await page.locator('.brochure-page').count(), 9);
  assert.equal(await page.locator('#location .context-gallery img').count(), 3);
  assert.equal(await page.locator('#contact img').count(), 0);
  const brokenImages = await page.locator('main img').evaluateAll(images => images.filter(image => !image.complete || !image.naturalWidth).map(image => image.src));
  assert.deepEqual(brokenImages, []);
  await page.screenshot({ path:'tmp/pdfs/blean-review/web-desktop.png', fullPage:true });
  await page.locator('#hero').screenshot({ path:'tmp/pdfs/blean-review/hero-desktop.png' });
  await page.locator('#location').screenshot({ path:'tmp/pdfs/blean-review/location-desktop.png' });
  await page.locator('#location .context-gallery .zoom-image').first().click();
  assert.equal(await page.locator('#image-viewer').isVisible(), true);
  await page.keyboard.press('Escape');
  await page.waitForFunction(() => document.body.style.overflow === '');
  await page.locator('#ground-floor .zoom-image').click();
  assert.equal(await page.locator('#image-viewer').isVisible(), true);
  await page.keyboard.press('Escape');
  assert.equal(await page.locator('#image-viewer').isVisible(), false);
  await page.waitForFunction(() => document.body.style.overflow === '');
  assert.equal(await page.evaluate(() => document.body.style.overflow), '');
  for (const width of [375, 390, 768, 1440]) {
    await page.setViewportSize({ width, height:900 });
    assert.equal(await page.evaluate(() => document.documentElement.scrollWidth <= window.innerWidth), true, `Horizontal overflow at ${width}px`);
    const heroFooterFits = await page.locator('#hero').evaluate(hero => hero.querySelector('.page-foot').getBoundingClientRect().bottom <= hero.getBoundingClientRect().bottom);
    assert.equal(heroFooterFits, true, `Cover footer clipped at ${width}px`);
  }
  await page.setViewportSize({ width:390, height:844 });
  await page.locator('#hero').scrollIntoViewIfNeeded();
  await page.locator('#menu-toggle').click();
  assert.equal(await page.locator('#menu-toggle').getAttribute('aria-expanded'), 'true');
  await page.locator('#nav-links a[href="#proposed"]').click();
  assert.equal(await page.locator('#menu-toggle').getAttribute('aria-expanded'), 'false');
  await page.evaluate(() => { document.documentElement.style.scrollBehavior='auto'; window.scrollTo(0,0); });
  await page.screenshot({ path:'tmp/pdfs/blean-review/web-mobile.png', fullPage:true });
  await page.locator('#hero').screenshot({ path:'tmp/pdfs/blean-review/hero-mobile.png' });
  await page.locator('#location-context').screenshot({ path:'tmp/pdfs/blean-review/context-mobile.png' });
  await page.emulateMedia({ media:'print' });
  await page.setViewportSize({ width:794, height:1123 });
  const printLayout = await page.locator('.brochure-page').evaluateAll(sections => sections.map(section => {
    const bounds = section.getBoundingClientRect();
    const children = [...section.querySelectorAll('.page-inner > *')].map(child => child.getBoundingClientRect());
    return { id:section.id, height:bounds.height, contentBottom:Math.max(...children.map(rect => rect.bottom))-bounds.top, clipped:children.some(rect => rect.bottom>bounds.bottom+1) };
  }));
  assert.deepEqual(printLayout.filter(page => page.clipped), [], 'Print content extends past page edge');
  const download = await page.locator('a.download').getAttribute('href');
  assert.equal(download, '../output/pdf/monte-bre-ssh-brochure.pdf');
  assert.deepEqual(issues, []);
  console.log(JSON.stringify({ result:'PASS', images:'All loaded', pages:9, locationImages:3, contactImages:0, responsiveWidths:[375,390,768,1440], imageViewer:'Plans and context images opened and closed with Escape', mobileMenu:'Opened, navigated and closed', printLayout }, null, 2));
} finally {
  await browser.close();
}
