مشروع تطبيق فرحة أسيوط - Android + Supabase

تم تضمين أحدث صفحة الإدارة التي تحتوي على اختيار صور متعددة وفيديو من الجهاز، كما تم تفعيل نافذة اختيار الملفات داخل Android WebView.

طريقة استخراج APK دون تثبيت Android Studio على جهازك:
1) ارفع مجلد FarhetAssiutAndroid إلى مستودع GitHub جديد (اسم مقترح: farhet-assiut-android).
2) تأكد أن الفرع اسمه main أو master.
3) افتح المستودع على GitHub ثم Actions.
4) اختر Build Farhet Assiut APK ثم Run workflow (أو انتظر البناء التلقائي بعد الرفع).
5) بعد نجاح البناء افتح نتيجة التشغيل وانزل إلى Artifacts.
6) نزّل Farhet-Assiut-APK.zip وافك ضغطه؛ ستجد app-debug.apk.
7) انقل APK إلى هاتف Android وثبّته، واسمح بالتثبيت من هذا المصدر إذا طلب الهاتف ذلك.

إعداد Supabase:
- راجع ملف SUPABASE_SETUP_AR.sql ونفّذه في SQL Editor إذا لم تكن نفذته سابقاً.
- استخدم بريد المدير المسموح به: hsnly7099@gmail.com.
- التطبيق يستخدم Supabase URL وPublishable key فقط. لا تضف service_role أو أي Secret داخل التطبيق.
- يلزم اتصال إنترنت لتسجيل الدخول ومزامنة الخدمات والحجوزات ورفع الوسائط.
- تأكد من إنشاء Storage bucket باسم service-media وسياسات الرفع المناسبة قبل تجربة رفع الصور والفيديو.

إعدادات البناء: Android Gradle Plugin 8.7.3، Gradle 8.9، JDK 17، compileSdk 35، minSdk 23.
