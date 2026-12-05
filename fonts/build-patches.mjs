import { createHash } from 'node:crypto';
import { readFileSync, readdirSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const [originalDirectory, modifiedDirectory, outputFile] = process.argv.slice(2);
const anchor = 32;
const stride = 16;
const sha256 = bytes => createHash('sha256').update(bytes).digest('hex');
const files = [];

for (const name of readdirSync(modifiedDirectory).filter(name => name.endsWith('.otf'))) {
  const original = readFileSync(join(originalDirectory, name));
  const modified = readFileSync(join(modifiedDirectory, name));
  const positions = new Map();
  for (let offset = 0; offset + anchor <= original.length; offset += stride) {
    const key = original.subarray(offset, offset + anchor).toString('latin1');
    positions.set(key, offset);
  }

  const commands = [];
  let start = 0;
  for (let offset = 0; offset + anchor <= modified.length;) {
    const key = modified.subarray(offset, offset + anchor).toString('latin1');
    const position = positions.get(key);
    if (position === undefined) {
      offset++;
      continue;
    }

    let before = 0;
    while (offset - before > start && position - before > 0 &&
           modified[offset - before - 1] === original[position - before - 1]) before++;
    let after = anchor;
    while (offset + after < modified.length && position + after < original.length &&
           modified[offset + after] === original[position + after]) after++;

    if (offset - before > start) {
      commands.push({ data: modified.subarray(start, offset - before).toString('base64') });
    }
    commands.push({ offset: position - before, length: before + after });
    offset += after;
    start = offset;
  }
  if (start < modified.length) commands.push({ data: modified.subarray(start).toString('base64') });

  const rebuilt = Buffer.concat(commands.map(command => command.data
    ? Buffer.from(command.data, 'base64')
    : original.subarray(command.offset, command.offset + command.length)));
  if (!rebuilt.equals(modified)) throw new Error(`Verification failed for ${name}`);
  files.push({ name, original: sha256(original), modified: sha256(modified), commands });
}

if (files.length !== 10) throw new Error('Expected ten Nimbus Sans font faces.');
writeFileSync(outputFile, JSON.stringify(files));
