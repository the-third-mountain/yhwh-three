// Use the same application and integration suite for both workspace interfaces.
const path = require('node:path');
const { elSource } = require('../lib/el.cjs');
process.env.YHWH_TEST_INTERFACE = 'three';
process.env.YHWH_THREE_EFFECTS = path.resolve(__dirname, '../app/renderer.js');
require(path.join(elSource(), 'src/yhwh-default/test/ui.cjs'));
