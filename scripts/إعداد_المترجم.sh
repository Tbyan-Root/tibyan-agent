#!/bin/sh
# إعداد مترجم تبيان لمكتبة الوكيل: يستعمل $TIBYAN إن كان صالحًا، وإلا يبني/يجلب
# مستودع tibyan-c بجوار هذا المستودع (../tibyan-c) كما تفترض أوامر التشغيل.
# الاستعمال من جذر المستودع:  sh scripts/إعداد_المترجم.sh
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
SIDE=$(dirname "$ROOT")/tibyan-c
REPO_URL="https://github.com/Tbyan-Root/tibyan-c.git"

ok() { [ -n "${1:-}" ] && [ -x "$1" ]; }

if ok "${TIBYAN:-}"; then
    echo "المترجم من \$TIBYAN: $TIBYAN"
    "$TIBYAN" --version || true
    exit 0
fi

if ok "$SIDE/tibyan"; then
    echo "المترجم موجود: $SIDE/tibyan"
    "$SIDE/tibyan" --version || true
    exit 0
fi

if [ -d "$SIDE/.git" ]; then
    echo "تحديث $SIDE"
    git -C "$SIDE" pull --ff-only
elif [ -e "$SIDE" ]; then
    echo "المسار $SIDE موجود وليس مستودع git — أزحه أو ضع المترجم في \$TIBYAN." >&2
    exit 1
else
    echo "جلب tibyan-c إلى $SIDE"
    git clone --depth 1 "$REPO_URL" "$SIDE"
fi

echo "بناء المترجم"
make -C "$SIDE"

if ok "$SIDE/tibyan"; then
    "$SIDE/tibyan" --version || true
    echo "تم. صدّر المسار: export TIBYAN=\"$SIDE/tibyan\""
else
    echo "فشل البناء: لا يوجد $SIDE/tibyan" >&2
    exit 1
fi
