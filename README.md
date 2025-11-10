# FindMyPhone (Anti-theft) - Minimal scaffold

هذه نسخة مُهيّئة للبناء على GitHub Actions. المميزات المضافة:
- يطلب الأذونات (SMS + Location) عند التشغيل الأول
- أوامر عبر SMS: LOCATE, LOCK, ALARM, DATAON (SECRET يجب أن يتبع الأمر)
- يرسل رابط Google Maps في الرد على LOCATE
- زر لتفعيل Device Admin داخل التطبيق
- Gradle wrapper scripts و workflow جاهزين (ملاحظة: gradle-wrapper.jar غير مضمن — runner قد يحتاج Gradle أو توليد wrapper)

استخدام سريع:
1. استبدل `mySecret123` في SmsCommandReceiver.kt بكلمة سر قوية خاصة بك.
2. ضع ملف صوتي `alarm_sound.mp3` في `app/src/main/res/raw/` لتحريك ميزة الإنذار.
3. ارفع المشروع إلى مستودع GitHub ثم اذهب إلى Actions -> Build APK لتشغيل الـ workflow.
4. بعد انتهاء الـ Action، حمّل artifact باسم `findmyphone-apk` لتحصل على APK جاهز للتثبيت.
5. بعد تثبيت على جهازك، افتح التطبيق واطلب الأذونات وفعّل Device Admin من التطبيق.
6. لإختبار، أرسل SMS من هاتف آخر: `LOCATE mySecret123` أو `ALARM mySecret123`

ملاحظة تقنية: إذا أردت أن أبني APK مباشرة وأعطيك رابط تحميل هنا، أحتاج إذن منك لتوقيع أو استخدام debug keystore آلي — ممكن أجهّز APK Debug وأرفعه هنا لو تحب (أقدر أعمله الآن).

قلّي لو تحب أجهز APK Debug وأدّيه لك للتحميل مباشرة.
