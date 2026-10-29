import { createHash } from "node:crypto";
import { mkdirSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { deflateSync } from "node:zlib";

const root = resolve("content/fixtures/synthetic-panorama-v1/assets");
mkdirSync(root, { recursive: true });

const crcTable = new Uint32Array(256);
for (let n = 0; n < 256; n += 1) {
  let value = n;
  for (let bit = 0; bit < 8; bit += 1) value = value & 1 ? 0xedb88320 ^ (value >>> 1) : value >>> 1;
  crcTable[n] = value >>> 0;
}

function crc32(buffer) {
  let crc = 0xffffffff;
  for (const byte of buffer) crc = crcTable[(crc ^ byte) & 0xff] ^ (crc >>> 8);
  return (crc ^ 0xffffffff) >>> 0;
}

function chunk(type, data) {
  const typeBuffer = Buffer.from(type, "ascii");
  const length = Buffer.alloc(4);
  length.writeUInt32BE(data.length);
  const checksum = Buffer.alloc(4);
  checksum.writeUInt32BE(crc32(Buffer.concat([typeBuffer, data])));
  return Buffer.concat([length, typeBuffer, data, checksum]);
}

function makePanorama(width, height, output) {
  const stride = width * 3 + 1;
  const raw = Buffer.allocUnsafe(stride * height);
  for (let y = 0; y < height; y += 1) {
    const row = y * stride;
    raw[row] = 0;
    const vertical = y / (height - 1);
    for (let x = 0; x < width; x += 1) {
      const longitude = (x / width) * Math.PI * 2;
      const wave = (Math.sin(longitude * 3) + Math.sin(longitude * 7) * 0.35 + 1.35) / 2.7;
      const horizon = Math.abs(vertical - 0.52);
      const offset = row + 1 + x * 3;
      if (vertical < 0.52) {
        raw[offset] = Math.round(24 + 45 * (1 - vertical) + 18 * wave);
        raw[offset + 1] = Math.round(70 + 75 * (1 - vertical) + 20 * wave);
        raw[offset + 2] = Math.round(120 + 105 * (1 - vertical));
      } else {
        const grid = (x % Math.max(1, Math.round(width / 32)) < 3 || y % Math.max(1, Math.round(height / 16)) < 3) ? 18 : 0;
        raw[offset] = Math.round(42 + 42 * wave + grid);
        raw[offset + 1] = Math.round(56 + 55 * wave + grid);
        raw[offset + 2] = Math.round(52 + 32 * wave + grid);
      }
      if (horizon < 0.008) {
        raw[offset] = 245;
        raw[offset + 1] = 190;
        raw[offset + 2] = 92;
      }
    }
  }

  const header = Buffer.alloc(13);
  header.writeUInt32BE(width, 0);
  header.writeUInt32BE(height, 4);
  header[8] = 8;
  header[9] = 2;
  const png = Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk("IHDR", header),
    chunk("IDAT", deflateSync(raw, { level: 9 })),
    chunk("IEND", Buffer.alloc(0)),
  ]);
  writeFileSync(output, png);
  return { bytes: png.length, sha256: createHash("sha256").update(png).digest("hex") };
}

for (const [width, height, name] of [
  [4096, 2048, "panorama-4k.png"],
  [8192, 4096, "panorama-8k.png"],
]) {
  const output = resolve(root, name);
  const result = makePanorama(width, height, output);
  process.stdout.write(`${name} ${result.bytes} ${result.sha256}\n`);
}

