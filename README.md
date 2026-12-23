# معاً نقدر — مشروع Flutter

تطبيق «معاً نقدر» بنسخة Flutter كاملة، بنفس الشاشات والتصميم والألوان وخط Cairo والرسومات.

## المطلوب على الجهاز

- Flutter **3.50.3** (Dart **3.14.3**) أو أحدث إصدار مستقر.
- Android Studio مع Flutter plugin و Dart plugin.
- Android SDK (API 36) — يثبته Android Studio مع نفسه عادة.

للتأكد من الإصدار:

```
flutter --version
```

## فتح المشروع

1. افتح Android Studio.
2. **File → Open** واختَر مجلد المشروع هذا (`maqder`).
3. انتظر ما ينتهي Gradle من التحميل أول مرة.
4. لو طلب منك SDK، اختَر مسار Flutter SDK من **Settings → Languages & Frameworks → Flutter**.

أو من الطرفية:

```
cd maqder
flutter pub get
```

## التشغيل على الموبايل

1. وصّل الموبايل بالكابل وفعّل **USB debugging** من خيارات المطور.
2. من Android Studio اختَر الجهاز من القائمة فوق، وبعدين دوس **Run** (السهم الأخضر).
3. أو من الطرفية:

```
flutter run
```

## بناء ملف APK

من Android Studio: **Build → Flutter → Build APK(s)**.

أو من الطرفية:

```
flutter build apk --release
```

مكان الملف بعد البناء:

```
build/app/outputs/flutter-apk/app-release.apk
```

نسخة لكل معمارية على حدة (أصغر حجمًا):

```
flutter build apk --split-per-abi
```

> ملاحظة: البناء الحالي يوقّع بـ debug key زي قالب Flutter الافتراضي، فتشغيله على الموبايل شغّال عادي. لو هتنشره على Google Play لازم تعمل signing key خاص بك وتضيفه في `android/app/build.gradle.kts`.

## شكل المشروع

```
lib/
  main.dart                    نقطة البداية
  app.dart                     MaterialApp والاتجاه من اليمين لليسار
  core/
    theme.dart                 الألوان والتدرجات والخط
    app_state.dart             الحالة والحفظ على الجهاز
    assets.dart                مسارات الصور
    routes.dart                أسماء الشاشات والتنقل
    format.dart                صياغة وقت الإشعارات
    photo_picker.dart          اختيار الصورة الشخصية من المعرض
  data/
    content.dart               نصوص التطبيق كلها (الأقسام، المواقف، الشارات…)
  models/
    app_progress.dart          بيانات المستخدم المحفوظة
    app_note.dart              عنصر في قائمة الإشعارات
  widgets/                     العناصر المشتركة (الأزرار، الهيدر، التاب، الأيقونات…)
  screens/                     كل شاشة في ملف مستقل
assets/
  images/                      الرسومات
  fonts/                       خط Cairo بأوزان 400 و700 و900
android/                       مشروع أندرويد جاهز
```

## الاختبارات

المشروع فيه اختبارات للبازل (الدوس ما بيعملش حاجة، والسحب لمكان غلط بيرجّع القطعة، والسحب للمكان الصح بيحطها، وخمس قطع بتخلّص الصورة)، ولزرار الرجوع (رجوع واحدة بترجع شاشة واحدة، والرجوع من الرئيسية بيقفل التطبيق)، وللصورة الشخصية (الدوس عليها بيفتح الإعدادات)، ولشاشة تغيير الصورة (القلم بيفتح المعرض والصورة بتتغير، والصورة بتتكبّر وتتقفل وترجع لنفس الشاشة):

```
flutter test
```

## ملاحظات

- كل البيانات (الاسم، الإيميل، الصورة، النقاط، الإشعارات، مستوى الصعوبة) محفوظة على الجهاز نفسه عن طريق `shared_preferences`، ومفيش سيرفر.
- الصورة الشخصية تُختار من معرض الموبايل عن طريق `image_picker`.
- التطبيق مقفول على الوضع الرأسي (portrait).
- اسم الحزمة: `com.mostafamoawad.maqder`.
- رخصة خط Cairo في `assets/fonts/Cairo-OFL.txt`.
