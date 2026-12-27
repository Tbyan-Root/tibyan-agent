# وكيل — وقت تشغيل وكيل بتبيان

مكتبة مكتوبة بلغة تبيان نفسها في ملفات `.tbn`، بلا مترجم أو أداة بناء خاصة بها.
المشروع كله داخل مجلد [`tibyan-agent/`](tibyan-agent/)، والشرح الكامل في
[`tibyan-agent/README.md`](tibyan-agent/README.md): سجل الأدوات، حلقة الوكيل،
السقوف، الإعادة، بث SSE، حفظ الجلسة واستئنافها، ومحاسبة الرموز والتكلفة.

## التشغيل

يحتاج مترجم تبيان من مستودع [tibyan-c](https://github.com/Tbyan-Root/tibyan-c).
من داخل `tibyan-agent/`:

```sh
../tibyan-c/tibyan run أمثلة/مثال_وكيل.tbn
sh اختبارات/تشغيل_الاختبارات.sh
```

مشغّل الاختبارات يستعمل `$TIBYAN` إن عُيّن، وإلا `../tibyan-c/tibyan`، وإلا `tibyan` من `PATH`.

## الرخصة

MIT — انظر [LICENSE](LICENSE).
