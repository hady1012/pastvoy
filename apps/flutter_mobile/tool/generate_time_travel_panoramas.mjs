// Generates the AI "time travel" 360° panoramas through Vercel AI Gateway.
//
// Run once, from apps/flutter_mobile, with your own key in the environment
// (never commit the key):
//
//   PowerShell:  $env:AI_GATEWAY_API_KEY = "<your key>"
//                node tool/generate_time_travel_panoramas.mjs
//
// Optional:
//   PASTVOY_IMAGE_MODEL   model id (default: bfl/flux-2-pro)
//   --only petra-demo     generate one place only
//   --force               regenerate images that already exist
//
// Output: assets/time_travel/images/<place>--<period>.jpg and an updated
// assets/time_travel/generated.json that the app reads.

import { existsSync, readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const folder = join(root, 'assets', 'time_travel');
const imagesFolder = join(folder, 'images');
const contentPath = join(folder, 'time_travel.json');
const generatedPath = join(folder, 'generated.json');

const apiKey = process.env.AI_GATEWAY_API_KEY;
if (!apiKey) {
  console.error(
    'Set AI_GATEWAY_API_KEY first (Vercel dashboard > AI Gateway > API Keys).',
  );
  process.exit(1);
}

const model = process.env.PASTVOY_IMAGE_MODEL || 'bfl/flux-2-pro';
const args = process.argv.slice(2);
const only = args.includes('--only') ? args[args.indexOf('--only') + 1] : null;
const force = args.includes('--force');

const content = JSON.parse(readFileSync(contentPath, 'utf8'));
const generated = existsSync(generatedPath)
  ? JSON.parse(readFileSync(generatedPath, 'utf8'))
  : { panoramas: {} };
generated.panoramas ??= {};
mkdirSync(imagesFolder, { recursive: true });

async function generate(prompt) {
  const response = await fetch(
    'https://ai-gateway.vercel.sh/v1/images/generations',
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${apiKey}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model,
        prompt,
        n: 1,
        size: '2048x1024',
        response_format: 'b64_json',
        providerOptions: {
          blackForestLabs: { outputFormat: 'jpeg', width: 2048, height: 1024 },
        },
      }),
    },
  );
  const text = await response.text();
  if (!response.ok) {
    throw new Error(`HTTP ${response.status}: ${text.slice(0, 400)}`);
  }
  const json = JSON.parse(text);
  const image = json.data?.[0];
  if (image?.b64_json) return Buffer.from(image.b64_json, 'base64');
  if (image?.url) {
    const download = await fetch(image.url);
    return Buffer.from(await download.arrayBuffer());
  }
  throw new Error('The response had no image.');
}

let made = 0;
let failed = 0;
for (const place of content.places) {
  if (only && place.destinationId !== only) continue;
  for (const period of place.periods) {
    const key = `${place.destinationId}--${period.id}`;
    const file = `images/${key}.jpg`;
    if (!force && generated.panoramas[key] && existsSync(join(folder, file))) {
      console.log(`skip  ${key} (already made)`);
      continue;
    }
    process.stdout.write(`make  ${key} ... `);
    try {
      const bytes = await generate(`${period.prompt} ${content.style}`);
      writeFileSync(join(folder, file), bytes);
      generated.panoramas[key] = { file, model, createdAt: new Date().toISOString() };
      writeFileSync(generatedPath, `${JSON.stringify(generated, null, 2)}\n`);
      console.log(`ok (${Math.round(bytes.length / 1024)} KB)`);
      made++;
    } catch (error) {
      console.log(`FAILED\n      ${error.message}`);
      failed++;
    }
  }
}
generated.model = model;
generated.generatedAt = new Date().toISOString();
writeFileSync(generatedPath, `${JSON.stringify(generated, null, 2)}\n`);
console.log(`\nDone: ${made} made, ${failed} failed.`);
if (failed) process.exitCode = 1;
