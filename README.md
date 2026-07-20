# 🕌 ترتيل (Tarteel)

## منصة ذكية لإدارة مراكز وحلقات القرآن الكريم

![Islamic Luxury Theme](https://img.shields.io/badge/Theme-Islamic%20Luxury-gold)
![Flutter](https://img.shields.io/badge/Flutter-3.24-blue)
![License](https://img.shields.io/badge/License-MIT-green)

### ✨ المميزات

- 🔐 **تسجيل الدخول** - بريد إلكتروني + Google
- 🏠 **لوحة التحكم** - إحصائيات وجلسات اليوم
- 📅 **الجلسات** - قلب النظام (Sessions)
- 👥 **إدارة الطلاب** - مع تتبع التقدم
- 📖 **الحفظ والمراجعة** - مع اقتراحات ذكية
- ⭐ **التقييم** - نقاط وجوائز
- 📊 **التقارير** - تصدير PDF, Excel, Word
- 🗑️ **سلة المحذوفات** - Soft Delete
- 🌙 **الوضع الليلي** - كامل
- 🌍 **RTL** - دعم كامل للعربية

### 🎨 التصميم

- Glassmorphism UI
- Material Design 3
- Islamic Luxury Colors (Gold & Teal)
- Premium Animations

### 🚀 التشغيل

```bash
flutter pub get
flutter run
```

### 📱 بناء APK

```bash
flutter build apk --release
```

أو استخدم GitHub Actions (متاح في `.github/workflows/build_apk.yml`)

### 📁 هيكل المشروع

```
lib/
├── core/           # الثوابت والأخطاء والتصميم
├── features/       # الشاشات الرئيسية
│   ├── auth/       # تسجيل الدخول
│   ├── dashboard/  # لوحة التحكم
│   ├── session/    # الجلسات (❤️ قلب النظام)
│   ├── student/    # الطلاب
│   ├── reports/    # التقارير
│   ├── settings/   # الإعدادات
│   └── trash/      # سلة المحذوفات
├── shared/         # المكونات المشتركة
└── config/         # التوجيه والحقن
```

### 👨‍💻 المطور

تم بناء هذا المشروع بواسطة فريق ترتيل

---

**🕌 ترتيل - لأجل كتاب الله**
