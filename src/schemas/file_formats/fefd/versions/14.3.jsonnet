// SPDX-License-Identifier: BSD-3-Clause
local base = import 'fefd/versions/5.2.jsonnet';
local pcug = import 'pcug.libjsonnet';

base {
  __patch__+: {
    version: '14.3',
    '$.schema[0].properties[?(@.physicalName == "race_code")]': pcug.race_code,
  },
}
