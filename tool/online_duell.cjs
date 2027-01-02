// Zwei Browserfenster spielen HoneyBadger Chess online gegeneinander (echtes
// WebRTC, lokal): Einladung, Antwort, Sicherheitscode, 10 Züge inkl. Rochade,
// Unterverwandlung zum Springer (Protokoll v2), privater Raum, Remis-Angebot.
// Aufruf: flutter build web …; python3 -m http.server 18420 -d build/web &
//   PLAYWRIGHT_PFAD=…/node_modules/playwright node tool/online_duell.cjs http://127.0.0.1:18420
const { chromium } = require(process.env.PLAYWRIGHT_PFAD || 'playwright');
const URL = process.argv[2];
const log = (...a) => console.log(new Date().toISOString().slice(11, 19), ...a);

async function bereit(page, name) {
  await page.goto(URL, { waitUntil: 'load' });
  await page.waitForSelector('flt-semantics-placeholder', { state: 'attached', timeout: 90000 });
  await page.evaluate(() => document.querySelector('flt-semantics-placeholder').click());
  await page.waitForTimeout(1500);
  await page.getByRole('button', { name: 'Überspringen' }).click({ timeout: 60000 }).catch(() => {});
  await page.getByRole('button', { name: /Online – direkt/ }).click({ timeout: 30000 });
  log(name, 'im Verbindungsbildschirm');
}

(async () => {
  const browser = await chromium.launch({
    args: ['--disable-features=WebRtcHideLocalIpsWithMdns', '--autoplay-policy=no-user-gesture-required',
      // Künstliches Mikrofon (Testton) für die Sprachnachricht.
      '--use-fake-ui-for-media-stream', '--use-fake-device-for-media-stream'],
  });
  // locale de-DE: die App folgt der Browsersprache, das Skript sucht deutsche Beschriftungen.
  const ctx = await browser.newContext({ locale: 'de-DE', permissions: ['clipboard-read', 'clipboard-write', 'microphone'], viewport: { width: 420, height: 860 } });
  const fehler = [];
  const a = await ctx.newPage();
  const b = await ctx.newPage();
  for (const [p, n] of [[a, 'A'], [b, 'B']]) {
    p.on('console', (m) => { if (m.type() === 'error') fehler.push(`${n}: ${m.text()}`); });
    p.on('pageerror', (e) => fehler.push(`${n} pageerror: ${e.message}`));
  }
  await bereit(a, 'A');
  await bereit(b, 'B');

  // A lädt ein
  await a.getByRole('button', { name: 'Einladen (Code erstellen)' }).click();
  await a.getByRole('button', { name: 'Code kopieren' }).click({ timeout: 60000 });
  const einladung = await a.evaluate(() => navigator.clipboard.readText());
  log('Einladungs-Code Länge', einladung.length);

  // B tritt bei
  await b.getByRole('button', { name: 'Beitreten (Code eingeben)' }).click();
  const feldB = b.getByRole('textbox').first();
  await feldB.click();
  await b.evaluate((t) => navigator.clipboard.writeText(t), einladung);
  await b.keyboard.press('Control+V');
  await b.waitForTimeout(500);
  const knoepfeB = await b.getByRole('button').allInnerTexts();
  log('B Knöpfe', JSON.stringify(knoepfeB));
  await b.getByRole('button', { name: /Antwort|Beitreten|Verbinden|erstellen/ }).last().click();
  await b.getByRole('button', { name: /kopieren/ }).click({ timeout: 60000 });
  const antwort = await b.evaluate(() => navigator.clipboard.readText());
  log('Antwort-Code Länge', antwort.length);

  // A setzt die Antwort ein
  const feldA = a.getByRole('textbox', { name: /Antwort-Code/ });
  await feldA.click();
  await a.evaluate((t) => navigator.clipboard.writeText(t), antwort);
  await a.keyboard.press('Control+V');
  await a.getByRole('button', { name: 'Verbinden' }).click();

  await a.waitForTimeout(8000);
  const textA = await a.locator('flt-semantics').allInnerTexts();
  const textB = await b.locator('flt-semantics').allInnerTexts();
  const codeA = (textA.join(' ').match(/\b\d{3}\s?\d{3}\b/) || [])[0];
  const codeB = (textB.join(' ').match(/\b\d{3}\s?\d{3}\b/) || [])[0];
  log('A sieht:', textA.join(' | ').slice(0, 400));
  log('B sieht:', textB.join(' | ').slice(0, 400));
  log('Sicherheitscode A/B:', codeA, codeB, codeA && codeA === codeB ? 'GLEICH' : 'UNGLEICH/FEHLT');
  if (!codeA || codeA !== codeB) throw new Error('Sicherheitscodes fehlen oder sind verschieden');
  await a.getByRole('button', { name: /^Stimmt (ue|ü)berein$/ }).last().click();
  await b.getByRole('button', { name: /^Stimmt (ue|ü)berein$/ }).last().click();
  await a.waitForTimeout(3000);
  log('A nach Bestätigung:', (await a.locator('flt-semantics').allInnerTexts()).join(' | ').slice(0, 500));
  // Partie starten (beide Seiten, falls nötig)
  for (const p of [a, b]) {
    const k = p.getByRole('button', { name: /SCHACH STARTEN/i });
    if (await k.count()) await k.first().click().catch(() => {});
  }
  await a.waitForTimeout(3000);
  const feld = (p, sq) => p.getByRole('button', { name: new RegExp('^' + sq + ',') }).first();
  const label = async (p, sq) => {
    const f = feld(p, sq);
    if (!(await f.count())) return null;
    return (await f.getAttribute('aria-label')) || (await f.innerText());
  };
  log('A Knöpfe Spiel:', JSON.stringify((await a.getByRole('button').allInnerTexts()).slice(0, 12)));
  log('A e2:', await label(a, 'e2'), '| B e7:', await label(b, 'e7'));
  // Wer ist Weiß? Der mit dem aktiven Zug-Hinweis - wir probieren A zuerst.
  let weiss = a, schwarz = b;
  const zuege = [['e2','e4'],['e7','e5'],['g1','f3'],['b8','c6'],['f1','c4'],['g8','f6'],['d2','d3'],['f8','c5'],['e1','g1'],['d7','d6'],
    // Weiß läuft mit dem a-Bauern durch und schlägt auf a8 – Umwandlung in einen Springer.
    ['a2','a4'],['h7','h6'],['a4','a5'],['h6','h5'],['a5','a6'],['g7','g6'],['a6','b7'],['g6','g5'],['b7','a8','weißer Springer']];
  let ok = 0, getauscht = false;
  for (let i = 0; i < zuege.length; i++) {
    const [von, nach, umwandlung] = zuege[i];
    const spieler = i % 2 === 0 ? weiss : schwarz;
    const gegner = i % 2 === 0 ? schwarz : weiss;
    await spieler.bringToFront();
    await feld(spieler, von).click({ timeout: 10000 });
    await spieler.waitForTimeout(300);
    await feld(spieler, nach).click({ timeout: 10000 });
    if (umwandlung) {
      await spieler.getByRole('button', { name: umwandlung, exact: true }).click({ timeout: 10000 });
    }
    await gegner.waitForTimeout(1500);
    const lSp = await label(spieler, nach), lGe = await label(gegner, nach);
    const gut = lSp && lGe && !lSp.includes('leer') && lSp.split(',')[1] === lGe.split(',')[1];
    log(`Zug ${i + 1} ${von}-${nach}:`, gut ? 'OK' : 'FEHLT', '|', lSp, '|', lGe);
    if (!gut && i === 0 && !getauscht) { getauscht = true; [weiss, schwarz] = [b, a]; i = -1; log('tausche Farben'); continue; }
    if (gut && umwandlung && !(lGe.includes(umwandlung) && lSp.includes(umwandlung))) {
      log('Umwandlung FEHLT beim Gegner:', lGe); break;
    }
    if (gut) ok++; else break;
  }
  log(`Züge über die Leitung angekommen: ${ok}/${zuege.length}`);

  // Privater Raum: Text + Datei von A nach B.
  let raumOk = false;
  try {
    for (const p of [a, b]) {
      await p.bringToFront();
      await p.getByRole('button', { name: /Privater Raum/ }).click({ timeout: 10000 });
    }
    await a.bringToFront();
    await a.getByRole('textbox', { name: /Nachricht/ }).click();
    await a.keyboard.type('Hallo aus Fenster A');
    await a.getByRole('button', { name: 'Senden', exact: true }).last().click();
    await b.bringToFront();
    await b.locator('[aria-label*="Hallo aus Fenster A"]').first().waitFor({ state: 'attached', timeout: 15000 });
    log('Raum: Text bei B angekommen');
    await a.bringToFront();
    const [wahl] = await Promise.all([
      a.waitForEvent('filechooser', { timeout: 10000 }),
      a.getByRole('button', { name: /Datei senden/ }).click(),
    ]);
    await wahl.setFiles({ name: 'probe.pdf', mimeType: 'application/pdf', buffer: Buffer.alloc(300000, 7) });
    await b.bringToFront();
    await b.locator('[aria-label*="probe.pdf"]').first().waitFor({ state: 'attached', timeout: 30000 });
    await b.getByRole('button', { name: 'Speichern', exact: true }).last().waitFor({ timeout: 30000 });
    log('Raum: Datei probe.pdf (300 KB) bei B vollständig + geprüft');
    // Sprachnachricht: A nimmt ~2 s auf und sendet, B muss sie abspielen können.
    await a.bringToFront();
    await a.getByRole('button', { name: /Sprachnachricht aufnehmen/ }).click();
    await a.getByRole('button', { name: /Sprachnachricht senden/ }).waitFor({ timeout: 10000 });
    await a.waitForTimeout(2200);
    await a.getByRole('button', { name: /Sprachnachricht senden/ }).click();
    await b.bringToFront();
    await b.locator('[aria-label*="Sprachnachricht-"]').first().waitFor({ state: 'attached', timeout: 30000 });
    await b.getByRole('button', { name: 'Abspielen' }).last().waitFor({ state: 'attached', timeout: 30000 });
    const sprache = await b.locator('[aria-label*="Sprachnachricht-"]').first().getAttribute('aria-label');
    log('Raum: Sprachnachricht bei B angekommen:', (sprache || '').replace(/\s+/g, ' ').slice(0, 90));
    raumOk = true;
    await a.screenshot({ path: require('os').tmpdir() + '/hbc-raum-a.png' }).catch(() => {});
    await b.screenshot({ path: require('os').tmpdir() + '/hbc-raum-b.png' }).catch(() => {});
  } catch (e) {
    log('Raum FEHLER', e.message.split('\n')[0]);
    await a.screenshot({ path: require('os').tmpdir() + '/hbc-raum-a.png' }).catch(() => {});
    await b.screenshot({ path: require('os').tmpdir() + '/hbc-raum-b.png' }).catch(() => {});
  }
  // Remis-Angebot: Schwarz bietet an, Weiß nimmt an – beide sehen „Remis vereinbart.“
  let remisOk = false;
  // Flutter-Web legt Texte meist als aria-label ab, nicht als DOM-Text.
  const sicht = (p, t) => p.locator(`[aria-label*="${t}"]`).or(p.getByText(t, { exact: true })).first();
  try {
    for (const p of [a, b]) {
      await p.bringToFront();
      const zurueck = p.getByRole('button', { name: /^Zurück$/ });
      if (await zurueck.count()) await zurueck.first().click({ timeout: 10000 });
      await p.waitForTimeout(800);
    }
    await schwarz.bringToFront();
    await schwarz.getByRole('button', { name: 'Weitere Aktionen' }).click({ timeout: 10000 });
    await schwarz.getByRole('menuitem', { name: 'Remis anbieten' })
      .or(schwarz.getByRole('button', { name: 'Remis anbieten' })).first().click({ timeout: 10000 });
    await weiss.bringToFront();
    await sicht(weiss, 'Remis-Angebot').waitFor({ state: 'attached', timeout: 15000 });
    await weiss.getByRole('button', { name: 'Annehmen' }).click({ timeout: 10000 });
    for (const p of [weiss, schwarz]) {
      await p.bringToFront();
      await sicht(p, 'Remis vereinbart.').waitFor({ state: 'attached', timeout: 15000 });
    }
    log('Remis: angeboten (Schwarz), angenommen (Weiß), beide „Remis vereinbart.“');
    remisOk = true;
  } catch (e) {
    log('Remis FEHLER', e.message.split('\n')[0]);
  }
  await a.screenshot({ path: require('os').tmpdir() + '/hbc-duell-a.png' });
  await b.screenshot({ path: require('os').tmpdir() + '/hbc-duell-b.png' });
  log('Konsolenfehler:', fehler.length ? fehler.slice(0, 10) : 'keine');
  if (ok !== zuege.length || fehler.length || !raumOk || !remisOk) process.exitCode = 1;
  await browser.close();
})().catch((e) => { console.error('ABBRUCH', e.message); process.exit(1); });
