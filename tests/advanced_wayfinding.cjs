const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');

const entries = [
  {
    site: 'signal_lab',
    signs: [
      { at: [12, 1, 8], support: [12, 0, 8], text: 'SHORT > MEDIUM' },
      { at: [3, 1, 13], support: [3, 0, 13], text: 'CONFIRM' }
    ],
    controls: [[-8, 1, 9, /stone_button/], [0, 1, 9, /stone_button/],
      [8, 1, 9, /stone_button/], [0, 1, 13, /stone_button/]],
    guidance: ['SHORT > MEDIUM', 'Then long', 'South key to confirm']
  },
  {
    site: 'return_beacon',
    signs: [
      { at: [3, 1, 20], support: [3, 0, 20], text: 'FOUR BEARINGS' }
    ],
    controls: [[-17, 1, -13, /lever/], [17, 1, -13, /lever/],
      [-17, 1, 13, /lever/], [17, 1, 13, /lever/], [0, 1, 20, /stone_button/]],
    guidance: ['Raise all 4', 'Any order', 'Then record']
  },
  {
    site: 'surveyor_infirmary',
    signs: [
      { at: [-7, 1, 5], support: [-7, 0, 5], text: 'READ FOUR CHARTS' },
      { at: [3, 1, 14], support: [3, 0, 14], text: 'RECORDER KEY' }
    ],
    controls: [[-12, 2, -11, /stone_button/], [12, 2, -11, /stone_button/],
      [-12, 2, 9, /stone_button/], [12, 2, 9, /stone_button/], [0, 2, 14, /stone_button/]],
    guidance: ['Bedside keys', 'Any order', 'Then recorder']
  },
  {
    site: 'mirror_observatory',
    signs: [
      { at: [4, 1, -4], support: [4, 0, -4], text: 'THREE LEVERS' },
      { at: [4, 1, -12], support: [4, 0, -12], text: 'SIGHTING KEY' }
    ],
    controls: [[-20, 1, -8, /lever/], [20, 1, -8, /lever/],
      [0, 1, 16, /lever/], [0, 1, -12, /stone_button/]],
    guidance: ['Set all three', 'Any order', 'After three levers']
  }
];

for (const entry of entries) {
  const buildPath = `data/quiet_trace/function/sites/${entry.site}/build.mcfunction`;
  const guidePath = `data/quiet_trace/function/sites/${entry.site}/wayfinding.mcfunction`;
  assert.ok(fs.existsSync(guidePath), `${entry.site} is missing its interaction guidance`);
  const build = fs.readFileSync(buildPath, 'utf8').trimEnd();
  assert.ok(build.endsWith(`function quiet_trace:sites/${entry.site}/wayfinding`),
    `${entry.site} guidance must run after the final site builder`);
  const guide = fs.readFileSync(guidePath, 'utf8');
  const placed = model(entry.site);
  for (const { at, support, text } of entry.signs) {
    const sign = placed.get(...at);
    assert.match(sign, /dark_oak_sign\[/, `${entry.site} sign ${text} is missing from the replay`);
    assert.match(placed.get(...support), /^(polished_deepslate|polished_andesite|cut_copper|cobbled_deepslate)$/
      `${entry.site} sign ${text} lacks a full-block floor support`);
    assert.ok(guide.toLowerCase().includes(text.toLowerCase()) && guide.includes('has_glowing_text:1b') && guide.includes('color:"yellow"'),
      `${entry.site} sign ${text} must be concise yellow guidance`);
  }
  for (const phrase of entry.guidance) assert.ok(guide.toLowerCase().includes(phrase.toLowerCase()),
    `${entry.site} guidance omits ${phrase}`);
  for (const [x, y, z, pattern] of entry.controls) assert.match(placed.get(x, y, z), pattern,
    `${entry.site} must retain the original control at ${x},${y},${z}`);
  const staged = 'data/quiet_trace/function/geography/campaign/generated/construct_part';
  assert.ok(fs.readdirSync(staged).filter(name => name.endsWith('.mcfunction'))
    .some(name => fs.readFileSync(`${staged}/${name}`, 'utf8')
      .includes(`function quiet_trace:sites/${entry.site}/wayfinding`)),
    `${entry.site} guidance must be included in staged campaign construction`);
}

console.log('Four multi-control site guidance passes preserve their existing controls and staged construction calls.');
