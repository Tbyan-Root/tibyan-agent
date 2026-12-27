#!/bin/sh
# تشغيل اختبارات مكتبة الوكيل من أي مجلد.
# المترجم: $TIBYAN إن عُيّن، وإلا ../tibyan-c/tibyan بجوار المشروع، وإلا tibyan من PATH.
set -eu
cd "$(dirname "$0")/.."
if [ -n "${TIBYAN:-}" ]; then
    BIN="$TIBYAN"
elif [ -x "../tibyan-c/tibyan" ]; then
    BIN="../tibyan-c/tibyan"
else
    BIN="tibyan"
fi
mkdir -p اختبارات/حالة_اختبار أمثلة/حالة
exec "$BIN" run اختبارات/اختبارات_وكيل.tbn
