/// 📋 App Constants
class AppConstants {
  AppConstants._();

  static const String appName = 'ترتيل';
  static const String appNameEn = 'Tarteel';
  static const String version = '1.0.0';

  // Database
  static const String dbName = 'tarteel.db';
  static const int dbVersion = 1;

  // Cache
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String settingsKey = 'app_settings';

  // Pagination
  static const int defaultPageSize = 20;

  // Session
  static const int defaultAyahSuggestion = 5;
  static const int trashRetentionDays = 30;
}

/// 🔐 User Roles
enum UserRole {
  superAdmin('مدير النظام', 'super_admin'),
  orgAdmin('مدير المنظمة', 'org_admin'),
  centerManager('مدير المركز', 'center_manager'),
  supervisor('مشرف', 'supervisor'),
  teacher('معلم', 'teacher'),
  assistant('مساعد معلم', 'assistant'),
  student('طالب', 'student'),
  guardian('ولي أمر', 'guardian');

  final String arabicName;
  final String apiValue;
  const UserRole(this.arabicName, this.apiValue);
}

/// 📅 Academic Season Types
enum SeasonType {
  semester('فصل دراسي', 'semester'),
  ramadan('رمضان', 'ramadan'),
  summer('دورة صيفية', 'summer'),
  custom('موسم مخصص', 'custom'),
  year('عام دراسي', 'year');

  final String arabicName;
  final String apiValue;
  const SeasonType(this.arabicName, this.apiValue);
}

/// 🎯 Session Status
enum SessionStatus {
  draft('مسودة', 'draft'),
  active('نشطة', 'active'),
  completed('مكتملة', 'completed'),
  cancelled('ملغاة', 'cancelled');

  final String arabicName;
  final String apiValue;
  const SessionStatus(this.arabicName, this.apiValue);
}

/// ✅ Attendance Status
enum AttendanceStatus {
  present('حاضر', 'present'),
  absent('غائب', 'absent'),
  excused('معذور', 'excused'),
  late('متأخر', 'late');

  final String arabicName;
  final String apiValue;
  const AttendanceStatus(this.arabicName, this.apiValue);
}

/// ⭐ Quality Levels
enum QualityLevel {
  excellent('ممتاز', 'excellent', 5),
  good('جيد', 'good', 4),
  average('متوسط', 'average', 3),
  needsWork('يحتاج عمل', 'needs_work', 2),
  notMemorized('لم يحفظ', 'not_memorized', 1);

  final String arabicName;
  final String apiValue;
  final int score;
  const QualityLevel(this.arabicName, this.apiValue, this.score);
}

/// 📊 Report Types
enum ReportType {
  attendance('الحضور', 'attendance'),
  memorization('الحفظ', 'memorization'),
  revision('المراجعة', 'revision'),
  evaluation('التقييم', 'evaluation'),
  comprehensive('شامل', 'comprehensive'),
  points('النقاط', 'points'),
  rewards('الجوائز', 'rewards');

  final String arabicName;
  final String apiValue;
  const ReportType(this.arabicName, this.apiValue);
}

/// 📤 Export Formats
enum ExportFormat {
  pdf('PDF', 'pdf'),
  excel('Excel', 'excel'),
  word('Word', 'word');

  final String arabicName;
  final String apiValue;
  const ExportFormat(this.arabicName, this.apiValue);
}
