const { execFileSync } = require('node:child_process');
const path = require('node:path');

function elSource() {
  if (process.env.YHWH_EL_SOURCE) return path.resolve(process.env.YHWH_EL_SOURCE);
  try {
    return execFileSync('yhwh-el', ['--source-root'], { encoding: 'utf8' }).trim();
  } catch (error) {
    throw new Error('Install yhwh-el or set YHWH_EL_SOURCE to its checkout.', { cause: error });
  }
}

module.exports = { elSource };
