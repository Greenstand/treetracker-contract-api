'use strict';
const fs = require('fs'), path = require('path');
exports.up = db => db.runSql(fs.readFileSync(path.join(__dirname, 'sqls', '20261128100000-agreement-event-history-up.sql'), 'utf8'));
exports.down = db => db.runSql(fs.readFileSync(path.join(__dirname, 'sqls', '20261128100000-agreement-event-history-down.sql'), 'utf8'));
