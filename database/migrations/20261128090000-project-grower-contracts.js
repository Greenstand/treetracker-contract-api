'use strict';
const fs = require('fs'), path = require('path');
exports.up = db => db.runSql(fs.readFileSync(path.join(__dirname, 'sqls', '20261128090000-project-grower-contracts-up.sql'), 'utf8'));
exports.down = db => db.runSql(fs.readFileSync(path.join(__dirname, 'sqls', '20261128090000-project-grower-contracts-down.sql'), 'utf8'));
