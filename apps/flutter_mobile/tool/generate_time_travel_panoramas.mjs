// Generates the "time travel" media through Vercel AI Gateway:
//   1. AI 360° panoramas for every past period of every place (the "today"
//      period already uses a real panorama photo).
//   2. Natural recorded narration (a clear, friendly voice) for every line of
//      every film, in all 8 narration languages.
//
// Run from apps/flutter_mobile with your own key in the environment (never
// commit the key):
//
//   PowerShell:  $env:AI_GATEWAY_API_KEY = "<your key>"
//                node tool/generate_time_travel_panoramas.mjs
//
// Options:
//   --images            make only the 360° images
//   --voices            make only the narration recordings
//   --only petra-demo   one place only
//   --include-today     also make an AI image for "today"
//   --force             make again what already exists
//   --out <folder>      write into another copy of assets/time_travel
//                       (default: this project's assets/time_travel)
//   PASTVOY_IMAGE_MODEL  image model (default: bfl/flux-2-pro)
//   PASTVOY_VOICE_MODEL  speech model (default: first that works of
//                        openai/gpt-4o-mini-tts, openai/tts-1-hd, openai/tts-1)
//   PASTVOY_VOICE        voice name (default: nova)
//
// Output (relative to assets/time_travel):
//   images/<place>--<period>.jpg
//   audio/<place>--<period>--<language>-<line>.ogg
//   generated.json  (what the app reads)

import { existsSync, readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { join, dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const source = join(root, 'assets', 'time_travel');
const args = process.argv.slice(2);
const option = (name) =>
  args.includes(name) ? args[args.indexOf(name) + 1] : null;
const folder = option('--out') ? resolve(option('--out')) : source;
const only = option('--only');
const force = args.includes('--force');
const includeToday = args.includes('--include-today');
const doImages = !args.includes('--voices') || args.includes('--images');
const doVoices = !args.includes('--images') || args.includes('--voices');

const apiKey = process.env.AI_GATEWAY_API_KEY;
if (!apiKey) {
  console.error(
    'Set AI_GATEWAY_API_KEY first (Vercel dashboard > AI Gateway > API Keys).',
  );
  process.exit(1);
}

const imageModel = process.env.PASTVOY_IMAGE_MODEL || 'bfl/flux-2-pro';
const voiceName = process.env.PASTVOY_VOICE || 'nova';
const voiceModels = process.env.PASTVOY_VOICE_MODEL
  ? [process.env.PASTVOY_VOICE_MODEL]
  : ['openai/gpt-4o-mini-tts', 'openai/tts-1-hd', 'openai/tts-1'];

const languageNames = {
  en: 'English',
  he: 'Hebrew',
  ar: 'Arabic',
  fr: 'French',
  es: 'Spanish',
  de: 'German',
  it: 'Italian',
  pt: 'Portuguese',
};

const content = JSON.parse(
  readFileSync(join(source, 'time_travel.json'), 'utf8'),
);
const generatedPath = join(folder, 'generated.json');
const generated = existsSync(generatedPath)
  ? JSON.parse(readFileSync(generatedPath, 'utf8'))
  : existsSync(join(source, 'generated.json'))
    ? JSON.parse(readFileSync(join(source, 'generated.json'), 'utf8'))
    : {};
generated.panoramas ??= {};
generated.narration ??= {};
mkdirSync(join(folder, 'images'), { recursive: true });
mkdirSync(join(folder, 'audio'), { recursive: true });

const save = () =>
  writeFileSync(generatedPath, `${JSON.stringify(generated, null, 2)}\n`);

async function makeImage(prompt) {
  const response = await fetch(
    'https://ai-gateway.vercel.sh/v1/images/generations',
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${apiKey}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: imageModel,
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
  const image = JSON.parse(text).data?.[0];
  if (image?.b64_json) return Buffer.from(image.b64_json, 'base64');
  if (image?.url) {
    const download = await fetch(image.url);
    return Buffer.from(await download.arrayBuffer());
  }
  throw new Error('The response had no image.');
}

async function makeSpeech(model, text, language) {
  const response = await fetch(
    'https://ai-gateway.vercel.sh/v4/ai/speech-model',
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${apiKey}`,
        'ai-gateway-protocol-version': '0.0.1',
        'ai-speech-model-specification-version': '4',
        'ai-model-id': model,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        text,
        voice: voiceName,
        outputFormat: 'opus',
        instructions:
          `Speak ${languageNames[language]} like a calm, clear and friendly ` +
          'navigation voice: warm, natural, unhurried, with crisp ' +
          'pronunciation, like a tour guide speaking to one visitor.',
      }),
    },
  );
  const body = await response.text();
  if (!response.ok) {
    throw new Error(`HTTP ${response.status}: ${body.slice(0, 300)}`);
  }
  const audio = JSON.parse(body).audio;
  if (!audio) throw new Error('The response had no audio.');
  return Buffer.from(audio, 'base64');
}

let made = 0;
let failed = 0;

if (doImages) {
  for (const place of content.places) {
    if (only && place.destinationId !== only) continue;
    for (const period of place.periods) {
      if (period.id === 'today' && !includeToday) continue;
      const key = `${place.destinationId}--${period.id}`;
      const file = `images/${key}.jpg`;
      if (!force && generated.panoramas[key] && existsSync(join(folder, file))) {
        console.log(`skip  ${key} (already made)`);
        continue;
      }
      process.stdout.write(`360°  ${key} ... `);
      try {
        const bytes = await makeImage(`${period.prompt} ${content.style}`);
        writeFileSync(join(folder, file), bytes);
        generated.panoramas[key] = {
          file,
          model: imageModel,
          createdAt: new Date().toISOString(),
        };
        save();
        console.log(`ok (${Math.round(bytes.length / 1024)} KB)`);
        made++;
      } catch (error) {
        console.log(`FAILED\n      ${error.message}`);
        failed++;
      }
    }
  }
}

if (doVoices) {
  // Pick the first speech model that works.
  let voiceModel = null;
  for (const candidate of voiceModels) {
    try {
      await makeSpeech(candidate, 'Hello.', 'en');
      voiceModel = candidate;
      break;
    } catch (error) {
      console.log(`voice model ${candidate} not available: ${error.message}`);
    }
  }
  if (!voiceModel) {
    console.error('No speech model worked; narration was not recorded.');
    failed++;
  } else {
    console.log(`Recording narration with ${voiceModel}, voice ${voiceName}`);
    const jobs = [];
    for (const place of content.places) {
      if (only && place.destinationId !== only) continue;
      for (const period of place.periods) {
        const key = `${place.destinationId}--${period.id}`;
        generated.narration[key] ??= {};
        for (const [language, lines] of Object.entries(period.narration)) {
          const clips = (generated.narration[key][language] ??= []);
          lines.forEach((text, index) => {
            const file = `audio/${key}--${language}-${index}.ogg`;
            const existing = clips[index];
            if (
              !force &&
              existing?.text === text &&
              existsSync(join(folder, file))
            ) {
              return;
            }
            jobs.push({ key, language, index, text, file, clips });
          });
        }
      }
    }
    console.log(`${jobs.length} lines to record`);
    let next = 0;
    async function worker() {
      while (next < jobs.length) {
        const job = jobs[next++];
        try {
          const bytes = await makeSpeech(voiceModel, job.text, job.language);
          writeFileSync(join(folder, job.file), bytes);
          job.clips[job.index] = { file: job.file, text: job.text };
          made++;
          console.log(`voice ${job.key} ${job.language} ${job.index} ok`);
        } catch (error) {
          failed++;
          console.log(
            `voice ${job.key} ${job.language} ${job.index} FAILED: ` +
              error.message,
          );
        }
        if ((made + failed) % 20 === 0) save();
      }
    }
    await Promise.all([worker(), worker(), worker(), worker()]);
    generated.voice = { model: voiceModel, voice: voiceName };
  }
}

generated.model = imageModel;
generated.generatedAt = new Date().toISOString();
save();
console.log(`\nDone: ${made} made, ${failed} failed. Files are in ${folder}`);
if (failed) process.exitCode = 1;
