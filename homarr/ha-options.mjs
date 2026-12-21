import fs from 'node:fs';

const key = process.argv[2];
const optionsPath = '/data/options.json';

if (!key) {
  process.exit(0);
}

try {
  const raw = fs.readFileSync(optionsPath, 'utf8');
  const options = JSON.parse(raw);
  const value = options[key];
  if (value !== undefined && value !== null) {
    process.stdout.write(String(value));
  }
} catch {
  // /data/options.json may not exist outside Home Assistant Supervisor
}
