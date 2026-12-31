// SPDX-License-Identifier: BSD-3-Clause
local base = import 'fefd/versions/14.3.jsonnet';
local pcug = import 'pcug.libjsonnet';

base {
  __patch__+: {
    '$.version': '19.3',
    '$.schema[0].properties[?(@.physicalName == "district_office_code")]': '<<<DELETE>>>',
    '$.schema[0].properties[?(@.physicalName == "_filler_2")]': pcug.filler('_filler_2', 12),
  },
}
