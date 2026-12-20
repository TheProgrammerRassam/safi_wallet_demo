<div align="center">

# صافي — Safi Wallet Demo

**محفظة رقمية عربية تجريبية مبنية باستخدام Flutter | An educational Arabic digital-wallet prototype built with Flutter**

[![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Android](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white)](https://developer.android.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

[المستودع على GitHub](https://github.com/TheProgrammerRassam/safi_wallet_demo) · [العربية](#العربية) · [English](#english) · [لقطات الشاشة | Screenshots](#لقطات-الشاشة--screenshots)

</div>

> [!WARNING]
> **تنبيه — هذا التطبيق تعليمي وتجريبي فقط.** لا يتصل بأي بنك أو محفظة أو جهة مالية حقيقية، ولا ينفّذ تحويلات أو مدفوعات حقيقية، ولا يرسل بيانات عبر الشبكة. جميع الأسماء والأرقام والأرصدة والبطاقات والعمليات والأسعار بيانات وهمية. لا تستخدم بياناتك الشخصية أو المالية الحقيقية داخل التطبيق.
>
> **Disclaimer — This app is for educational and demonstration purposes only.** It does not connect to any real bank, wallet, or financial institution, process real payments or transfers, or send data over a network. All names, numbers, balances, cards, transactions, and prices are fictional demo data. Do not enter real personal or financial information.

---

# العربية

## نبذة عن المشروع

**صافي (Safi Wallet Demo)** نموذج مستقل لمحاكاة تجربة استخدام محفظة رقمية عربية. يركّز على واجهة عربية تدعم اتجاه الكتابة من اليمين إلى اليسار (RTL)، وعلى تجربة تفاعلية محلية تعتمد بالكامل على بيانات وهمية قابلة للتعديل.

- **الاسم:** صافي — Safi Wallet Demo.
- **التقنية:** Flutter / Dart.
- **اللغة والاتجاه:** العربية وواجهة RTL.
- **الاتصال:** مصمم للعمل دون إنترنت، ولا يحتاج إلى خادم أو واجهة API.
- **البيانات:** وهمية ومحفوظة في الذاكرة أثناء تشغيل التطبيق فقط.
- **الهوية البصرية:** بنفسجي نيلي `#5A45E0` و`#2B1D7A`، مع لمسة نعناعية `#2DD4BF`.
- **التصنيف:** مشروع تعليمي وتجريبي، وليس منتجاً مالياً.

## المزايا

- **الدخول والتسجيل التجريبي:** قبول رقم هاتف مكوّن من 7 إلى 12 رقماً، وكلمة مرور تجريبية. يقبل التسجيل أي رمز تحقق مكوّن من 4 أرقام.
- **نوعا الحساب:** عميل / نقطة بيع، ووكيل.
- **الرئيسية:** عرض أرصدة وهمية بثلاث عملات (ر.ي، ر.س، `$`)، وإخفاء الرصيد، وإيداع تجريبي، وإجراءات سريعة، وخدمات، وحصالة، وآخر العمليات.
- **سجل العمليات:** البحث والفلاتر حسب نوع العملية، وملخص العمليات الواردة والصادرة، وإيصال تفصيلي.
- **التحويل التجريبي:** اختيار مستفيد محفوظ، وتحديد المبلغ والعملة والملاحظة، مع خيار الشحن التلقائي التجريبي عند نقص الرصيد.
- **الفواتير والشحن:** ست خدمات افتراضية: يمن موبايل، سبأفون، YOU، يمن نت، الكهرباء، والمياه.
- **رمز QR:** رمز استلام شخصي، ومحاكاة الدفع لدى أربعة متاجر وهمية.
- **البطاقات الرقمية:** إنشاء بطاقات وهمية، وإظهار أو إخفاء CVV، والتجميد والتفعيل، والشحن من رصيد الريال.
- **الحصالات:** إنشاء أهداف ادخار وهمية، ومتابعة نسبة الإنجاز، وإيداع مبالغ فيها.
- **الذهب:** محاكاة شراء وبيع الذهب بالجرام وفق سعر تجريبي ثابت.
- **لوحة التحكم بالبيانات الوهمية (Mock Control):** تعديل الاسم ورقم الهاتف ورقم الحساب والأرصدة والعملات والذهب ونوع الحساب، وإضافة عمليات مخصصة أو تفريغ السجل أو إعادة تعيين البيانات.
- **إعدادات الحساب:** تعديل بيانات الحساب التجريبي، وإعادة البيانات الافتراضية، وعرض معلومات التطبيق، وتسجيل الخروج.

## لقطات الشاشة | Screenshots

الصور التالية موجودة في مجلد `screenshots/`، وتُعرض مباشرة في صفحة المستودع على GitHub. أُبقيت أسماء الملفات كما هي في المشروع.

<p align="center">
  <img src="screenshots/00_final_login.png" alt="شاشة تسجيل الدخول النهائية | Final login screen" width="23%" />
  <img src="screenshots/01_login.png" alt="شاشة تسجيل الدخول | Login screen" width="23%" />
  <img src="screenshots/02_home.png" alt="الصفحة الرئيسية | Home dashboard" width="23%" />
  <img src="screenshots/03_transactions.png" alt="سجل العمليات | Transactions" width="23%" />
</p>
<p align="center">
  <img src="screenshots/04_services.png" alt="الخدمات | Services" width="23%" />
  <img src="screenshots/05_cards.png" alt="البطاقات الرقمية | Digital cards" width="23%" />
  <img src="screenshots/06_profile.png" alt="الملف الشخصي | Profile" width="23%" />
  <img src="screenshots/07_mock_control.png" alt="لوحة التحكم بالبيانات الوهمية | Mock Control" width="23%" />
</p>
<p align="center">
  <img src="screenshots/08_transfer.png" alt="التحويل التجريبي | Demo transfer" width="23%" />
  <img src="screenshots/09_receipt.png" alt="إيصال العملية | Transaction receipt" width="23%" />
  <img src="screenshots/10_bills.png" alt="الفواتير والشحن | Bills and top-ups" width="23%" />
  <img src="screenshots/11_qr.png" alt="رمز QR | QR code" width="23%" />
</p>
<p align="center">
  <img src="screenshots/12_money_box.png" alt="الحصالة وأهداف الادخار | Savings goals" width="23%" />
  <img src="screenshots/13_gold.png" alt="خدمة الذهب التجريبية | Demo gold feature" width="23%" />
</p>

> **ملاحظة:** أسماء خدمات الاتصالات والمرافق الظاهرة داخل البيانات التجريبية تُستخدم لأغراض التوضيح فقط. المشروع مستقل، ولا يعني ذلك وجود شراكة أو اعتماد أو ارتباط رسمي بأي شركة أو جهة مذكورة.

## المتطلبات

- تثبيت [Flutter SDK](https://docs.flutter.dev/get-started/install) وإعداد Android toolchain.
- جهاز Android أو محاكي Android.
- لا يحتاج التطبيق إلى حساب أو مفتاح API أو خادم خلفي.

## التشغيل

من مجلد المشروع:

```bash
flutter pub get
flutter run
```

للتجهيز والتشغيل دون اتصال، بعد توفر الحزم المطلوبة في ذاكرة Flutter المحلية:

```bash
flutter pub get --offline
flutter run --no-pub
```

## بناء ملف APK

نسخة Release لمعمارية Android ARM64، المناسبة لمعظم هواتف Android الحديثة:

```bash
flutter build apk --release --target-platform android-arm64 --no-pub
```

نسخة Release لمعمارية Android x64:

```bash
flutter build apk --release --target-platform android-x64 --no-pub
```

نسخة Debug:

```bash
flutter build apk --debug --no-pub
```

سيكون ملف APK عادةً في:

```text
build/app/outputs/flutter-apk/
```

## الاختبارات والتحقق

```bash
flutter analyze --no-pub
flutter test --no-pub
```

## الخصوصية والأمان وحدود النموذج

- التطبيق نموذج محلي ولا يتصل بخدمات مالية حقيقية ولا ينفّذ عمليات مالية فعلية.
- صُمم التطبيق للعمل دون اتصال بالشبكة. يمكن مراجعة `android/app/src/main/AndroidManifest.xml` للتحقق من أذونات التطبيق، والتأكد من عدم وجود صلاحية `INTERNET`.
- تسجيل الدخول ورمز التحقق آليتان تجريبيتان وليستا نظام مصادقة آمناً.
- البيانات محفوظة في الذاكرة أثناء الجلسة؛ إعادة تشغيل التطبيق تعيد القيم الافتراضية.
- لا توجد قاعدة بيانات أو خدمة خلفية أو واجهة API في هذا النموذج.
- لا تستخدم التطبيق لحفظ أموال أو كلمات مرور أو بيانات بطاقات أو معلومات شخصية حقيقية.

## الحزم والاعتماديات

وفق إعداد المشروع، لا توجد حزم خارجية مطلوبة؛ ويُستخدم `flutter_localizations` من Flutter SDK لدعم التوطين.

## بنية المشروع

```text
safi_wallet_demo/
├── android/                     # إعدادات منصة Android
├── lib/
│   ├── main.dart                # نقطة الدخول وإعداد RTL واللغة العربية
│   ├── models/
│   │   └── mock_models.dart     # النماذج والأنواع الوهمية
│   ├── state/
│   │   └── wallet_state.dart   # WalletController وWalletScope والمنطق المحلي
│   ├── theme/
│   │   └── app_theme.dart      # الثيم ودوال التنسيق
│   ├── widgets/                 # الشعار وشارة Demo والخلفية والعناصر المشتركة
│   └── screens/                 # شاشات التطبيق
├── screenshots/                # لقطات الشاشة المستخدمة في README
├── test/                        # اختبارات المشروع
├── LICENSE                      # رخصة MIT
├── README.md
└── pubspec.yaml
```

## المساهمة

المساهمات مرحّب بها، مثل تحسين تجربة الاستخدام، وإصلاح الأخطاء، وتحسين دعم أحجام الشاشات وإمكانية الوصول، وإضافة اختبارات. قبل إرسال Pull Request، شغّل `flutter analyze --no-pub` و`flutter test --no-pub`، واشرح التغيير بوضوح.

## الترخيص

هذا المشروع مرخّص بموجب **MIT License**. يمكنك الاطلاع على الشروط في ملف [LICENSE](LICENSE). يسمح الترخيص باستخدام الشيفرة وتعديلها وتوزيعها، بما في ذلك الاستخدام التجاري، مع الالتزام بإبقاء إشعار حقوق النشر ونص الترخيص.

---

# English

## Project overview

**Safi Wallet Demo** is an independent Flutter prototype that simulates the user experience of an Arabic digital wallet. It features an Arabic right-to-left (RTL) interface and interactive local flows powered entirely by editable mock data.

- **Name:** Safi Wallet Demo (صافي).
- **Technology:** Flutter / Dart.
- **Language and layout:** Arabic with RTL support.
- **Connectivity:** Designed to run offline; no server or API is required.
- **Data:** Fictional data stored in memory while the app is running.
- **Visual identity:** Indigo purple (`#5A45E0`, `#2B1D7A`) with a mint accent (`#2DD4BF`).
- **Project type:** Educational demo, not a financial product.

## Features

- **Demo sign-in and registration:** Accepts a 7–12 digit phone number and a demo password. Registration accepts any four-digit verification code.
- **Two account modes:** Customer / Point of Sale and Agent.
- **Home dashboard:** Mock balances in three currencies (YER, SAR, and `$`), balance visibility toggle, demo deposit, quick actions, services, savings goals, and recent activity.
- **Transaction history:** Search and filters by transaction type, incoming/outgoing summaries, and detailed receipts.
- **Demo transfers:** Saved beneficiaries, amount, currency, note, and an optional simulated auto top-up when the balance is insufficient.
- **Bills and top-ups:** Six mock services: Yemen Mobile, SabaFon, YOU, Yemen Net, electricity, and water.
- **QR:** Personal receive QR code and simulated payments at four fictional stores.
- **Digital cards:** Add mock cards, show or hide CVV, freeze or unfreeze cards, and top up using the local YER balance.
- **Savings goals:** Create mock savings goals, track progress, and deposit into a goal.
- **Gold:** Simulated gold buying and selling by gram at a fixed demo price.
- **Mock Control panel:** Edit the name, phone number, account number, currency balances, gold amount, and account mode; add custom transactions, clear history, or reset mock data.
- **Account settings:** Edit demo profile information, restore default data, view app information, and sign out.

## Screenshots

The screenshots below are stored in the `screenshots/` directory. Their filenames match the files in the project, so GitHub can render them directly in this README.

<p align="center">
  <img src="screenshots/00_final_login.png" alt="Final login screen" width="23%" />
  <img src="screenshots/01_login.png" alt="Login screen" width="23%" />
  <img src="screenshots/02_home.png" alt="Home dashboard" width="23%" />
  <img src="screenshots/03_transactions.png" alt="Transaction history" width="23%" />
</p>
<p align="center">
  <img src="screenshots/04_services.png" alt="Services" width="23%" />
  <img src="screenshots/05_cards.png" alt="Digital cards" width="23%" />
  <img src="screenshots/06_profile.png" alt="Profile" width="23%" />
  <img src="screenshots/07_mock_control.png" alt="Mock Control panel" width="23%" />
</p>
<p align="center">
  <img src="screenshots/08_transfer.png" alt="Demo transfer" width="23%" />
  <img src="screenshots/09_receipt.png" alt="Transaction receipt" width="23%" />
  <img src="screenshots/10_bills.png" alt="Bills and top-ups" width="23%" />
  <img src="screenshots/11_qr.png" alt="QR code" width="23%" />
</p>
<p align="center">
  <img src="screenshots/12_money_box.png" alt="Savings goals" width="23%" />
  <img src="screenshots/13_gold.png" alt="Demo gold feature" width="23%" />
</p>

> **Note:** The names of telecom and utility services shown in the mock data are used for demonstration only. This is an independent project and is not affiliated with, sponsored by, or endorsed by any mentioned company or institution.

## Requirements

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with the Android toolchain configured.
- An Android device or emulator.
- No account, API key, or backend service is required.

## Run locally

From the project directory:

```bash
flutter pub get
flutter run
```

For an offline setup, after the required packages are available in Flutter's local package cache:

```bash
flutter pub get --offline
flutter run --no-pub
```

## Build APK

Release APK for ARM64, suitable for most modern Android phones:

```bash
flutter build apk --release --target-platform android-arm64 --no-pub
```

Release APK for Android x64:

```bash
flutter build apk --release --target-platform android-x64 --no-pub
```

Debug APK:

```bash
flutter build apk --debug --no-pub
```

The generated APK is normally located in:

```text
build/app/outputs/flutter-apk/
```

## Tests and code analysis

```bash
flutter analyze --no-pub
flutter test --no-pub
```

## Privacy, security, and demo limitations

- The app is a local demo and does not connect to real financial services or process real financial transactions.
- The app is designed to work offline. Review `android/app/src/main/AndroidManifest.xml` to inspect app permissions and confirm that the `INTERNET` permission is absent.
- Sign-in and verification-code flows are simulated and are not secure authentication mechanisms.
- Data is stored in memory for the current session; restarting the app restores the default values.
- This demo does not include a database, backend service, or API.
- Never use the app to store real money, passwords, payment-card details, or personal information.

## Dependencies

According to the project configuration, no third-party packages are required. `flutter_localizations` is provided by the Flutter SDK for localization support.

## Project structure

```text
safi_wallet_demo/
├── android/                     # Android platform configuration
├── lib/
│   ├── main.dart                # Entry point, RTL, and Arabic locale
│   ├── models/
│   │   └── mock_models.dart     # Mock data models and types
│   ├── state/
│   │   └── wallet_state.dart   # WalletController, WalletScope, and local logic
│   ├── theme/
│   │   └── app_theme.dart      # Theme and formatting helpers
│   ├── widgets/                 # Logo, Demo badge, background, and shared widgets
│   └── screens/                 # Application screens
├── screenshots/                # Screenshots displayed in this README
├── test/                        # Project tests
├── LICENSE                      # MIT License
├── README.md
└── pubspec.yaml
```

## Contributing

Contributions are welcome, including UX improvements, bug fixes, responsive-layout improvements, accessibility enhancements, and additional tests. Before submitting a Pull Request, run `flutter analyze --no-pub` and `flutter test --no-pub`, and provide a clear description of your changes.

## License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for the full terms. The license permits use, modification, and redistribution, including commercial use, subject to retaining the copyright notice and license text.

---

<div align="center">

**صافي — Safi Wallet Demo**  
*محاكاة تعليمية لمحفظة رقمية عربية | An educational Arabic digital-wallet prototype.*

</div>
