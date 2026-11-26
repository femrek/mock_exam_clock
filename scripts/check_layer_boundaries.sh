#!/usr/bin/env bash
set -euo pipefail

if [ -d "lib/domain" ] && grep -rE "import 'package:(dio|dart_network_layer|openapi|flutter_secure_storage|flutter/)" lib/domain; then
  echo "❌ Domain layer must not depend on Data or Flutter packages."
  exit 1
fi

if [ -d "lib/ui" ] && grep -rE "import 'package:(dio|dart_network_layer|openapi)" lib/ui; then
  echo "❌ UI layer must not import networking/data packages directly."
  exit 1
fi

if [ -d "lib/core" ] && grep -rE "import 'package:exam_clock/(domain|data|ui|routing|di)/" lib/core; then
  echo "❌ Core layer must not import Domain, Data, UI, Routing, or DI layers."
  exit 1
fi

echo "✅ Layer boundary check passed."
