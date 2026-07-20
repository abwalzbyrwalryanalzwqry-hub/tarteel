import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 🌍 App Localization
class AppLocalizations {
  final Locale locale;
  late Map<String, String> _localizedStrings;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  Future<bool> load() async {
    String jsonString = await rootBundle.loadString(
      'assets/l10n/${locale.languageCode}.json',
    );
    Map<String, dynamic> jsonMap = json.decode(jsonString);
    _localizedStrings = jsonMap.map((key, value) {
      return MapEntry(key, value.toString());
    });
    return true;
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  String get appName => translate('app_name');
  String get login => translate('login');
  String get register => translate('register');
  String get email => translate('email');
  String get password => translate('password');
  String get fullName => translate('full_name');
  String get phone => translate('phone');
  String get forgotPassword => translate('forgot_password');
  String get noAccount => translate('no_account');
  String get haveAccount => translate('have_account');
  String get createAccount => translate('create_account');
  String get logout => translate('logout');
  String get dashboard => translate('dashboard');
  String get sessions => translate('sessions');
  String get students => translate('students');
  String get teachers => translate('teachers');
  String get circles => translate('circles');
  String get reports => translate('reports');
  String get settings => translate('settings');
  String get trash => translate('trash');
  String get search => translate('search');
  String get notifications => translate('notifications');
  String get save => translate('save');
  String get cancel => translate('cancel');
  String get delete => translate('delete');
  String get restore => translate('restore');
  String get edit => translate('edit');
  String get add => translate('add');
  String get close => translate('close');
  String get confirm => translate('confirm');
  String get attendance => translate('attendance');
  String get memorization => translate('memorization');
  String get revision => translate('revision');
  String get evaluation => translate('evaluation');
  String get points => translate('points');
  String get rewards => translate('rewards');
  String get notes => translate('notes');
  String get success => translate('success');
  String get error => translate('error');
  String get loading => translate('loading');
  String get noData => translate('no_data');
  String get filter => translate('filter');
  String get export => translate('export');
  String get print => translate('print');
  String get share => translate('share');
  String get fromDate => translate('from_date');
  String get toDate => translate('to_date');
  String get select => translate('select');
  String get all => translate('all');
  String get active => translate('active');
  String get inactive => translate('inactive');
  String get completed => translate('completed');
  String get pending => translate('pending');
  String get present => translate('present');
  String get absent => translate('absent');
  String get excused => translate('excused');
  String get late => translate('late');
  String get excellent => translate('excellent');
  String get good => translate('good');
  String get average => translate('average');
  String get needsWork => translate('needs_work');
  String get notMemorized => translate('not_memorized');
  String get surah => translate('surah');
  String get fromAyah => translate('from_ayah');
  String get toAyah => translate('to_ayah');
  String get pages => translate('pages');
  String get quality => translate('quality');
  String get previous => translate('previous');
  String get next => translate('next');
  String get student => translate('student');
  String get teacher => translate('teacher');
  String get assistant => translate('assistant');
  String get session => translate('session');
  String get date => translate('date');
  String get time => translate('time');
  String get location => translate('location');
  String get status => translate('status');
  String get type => translate('type');
  String get name => translate('name');
  String get description => translate('description');
  String get createdAt => translate('created_at');
  String get updatedAt => translate('updated_at');
  String get actions => translate('actions');
  String get view => translate('view');
  String get details => translate('details');
  String get summary => translate('summary');
  String get statistics => translate('statistics');
  String get total => translate('total');
  String get count => translate('count');
  String get percentage => translate('percentage');
  String get period => translate('period');
  String get daily => translate('daily');
  String get weekly => translate('weekly');
  String get monthly => translate('monthly');
  String get yearly => translate('yearly');
  String get custom => translate('custom');
  String get startDate => translate('start_date');
  String get endDate => translate('end_date');
  String get academicYear => translate('academic_year');
  String get season => translate('season');
  String get center => translate('center');
  String get branch => translate('branch');
  String get organization => translate('organization');
  String get welcome => translate('welcome');
  String get welcomeBack => translate('welcome_back');
  String get todaySessions => translate('today_sessions');
  String get totalStudents => translate('total_students');
  String get totalTeachers => translate('total_teachers');
  String var totalCircles => translate('total_circles');
  String get attendanceRate => translate('attendance_rate');
  String get memorizationRate => translate('memorization_rate');
  String get revisionRate => translate('revision_rate');
  String get evaluationRate => translate('evaluation_rate');
  String get pointsEarned => translate('points_earned');
  String get rewardsEarned => translate('rewards_earned');
  String get behavior => translate('behavior');
  String get participation => translate('participation');
  String get tajweed => translate('tajweed');
  String get recitation => translate('recitation');
  String get score => translate('score');
  String get grade => translate('grade');
  String get level => translate('level');
  String get beginner => translate('beginner');
  String get intermediate => translate('intermediate');
  String get advanced => translate('advanced');
  String get hifz => translate('hifz');
  String get tajweedLevel => translate('tajweed_level');
  String get guardians => translate('guardians');
  String get guardianName => translate('guardian_name');
  String get guardianPhone => translate('guardian_phone');
  String get birthDate => translate('birth_date');
  String get schoolGrade => translate('school_grade');
  String get joinDate => translate('join_date');
  String get specialization => translate('specialization');
  String get qualifications => translate('qualifications');
  String get ijazah => translate('ijazah');
  String get isMainTeacher => translate('is_main_teacher');
  String get isAssistant => translate('is_assistant');
  String get schedule => translate('schedule');
  String get days => translate('days');
  String get maxStudents => translate('max_students');
  String get currentStudents => translate('current_students');
  String get remaining => translate('remaining');
  String get full => translate('full');
  String get available => translate('available');
  String get autoSave => translate('auto_save');
  String get autoSaved => translate('auto_saved');
  String get lastSaved => translate('last_saved');
  String get draft => translate('draft');
  String get confirmDelete => translate('confirm_delete');
  String get confirmRestore => translate('confirm_restore');
  String get confirmPermanentDelete => translate('confirm_permanent_delete');
  String get deleteSuccess => translate('delete_success');
  String get restoreSuccess => translate('restore_success');
  String get saveSuccess => translate('save_success');
  String get updateSuccess => translate('update_success');
  String get createSuccess => translate('create_success');
  String get operationSuccess => translate('operation_success');
  String get operationFailed => translate('operation_failed');
  String get pleaseWait => translate('please_wait');
  String get noInternet => translate('no_internet');
  String get retry => translate('retry');
  String get refresh => translate('refresh');
  String get loadMore => translate('load_more');
  String get noMoreData => translate('no_more_data');
  String get pullToRefresh => translate('pull_to_refresh');
  String get releaseToRefresh => translate('release_to_refresh');
  String get refreshing => translate('refreshing');
  String get completedWithSuccess => translate('completed_with_success');
  String get completedWithErrors => translate('completed_with_errors');
  String get validationError => translate('validation_error');
  String get requiredField => translate('required_field');
  String get invalidEmail => translate('invalid_email');
  String get invalidPhone => translate('invalid_phone');
  String get passwordTooShort => translate('password_too_short');
  String get passwordsNotMatch => translate('passwords_not_match');
  String get selectAtLeastOne => translate('select_at_least_one');
  String get invalidDateRange => translate('invalid_date_range');
  String get startAfterEnd => translate('start_after_end');
  String get endBeforeStart => translate('end_before_start');
  String get ayahOutOfRange => translate('ayah_out_of_range');
  String get surahCompleted => translate('surah_completed');
  String get suggestNextSurah => translate('suggest_next_surah');
  String get continueMemorization => translate('continue_memorization');
  String get continueRevision => translate('continue_revision');
  String get lastMemorization => translate('last_memorization');
  String get lastRevision => translate('last_revision');
  String get suggested => translate('suggested');
  String get current => translate('current');
  String get next => translate('next');
  String get previous => translate('previous');
  String get first => translate('first');
  String get last => translate('last');
  String get of => translate('of');
  String get page => translate('page');
  String get from => translate('from');
  String get to => translate('to');
  String get showing => translate('showing');
  String get results => translate('results');
  String get noResults => translate('no_results');
  String get searchHint => translate('search_hint');
  String get clear => translate('clear');
  String get apply => translate('apply');
  String get reset => translate('reset');
  String get sortBy => translate('sort_by');
  String get order => translate('order');
  String get ascending => translate('ascending');
  String get descending => translate('descending');
  String get newest => translate('newest');
  String get oldest => translate('oldest');
  String get alphabetical => translate('alphabetical');
  String get recentlyUpdated => translate('recently_updated');
  String get recentlyDeleted => translate('recently_deleted');
  String get deletedItems => translate('deleted_items');
  String get deleteDate => translate('delete_date');
  String get deletedBy => translate('deleted_by');
  String get expiresAt => translate('expires_at');
  String get daysRemaining => translate('days_remaining');
  String get restoreAll => translate('restore_all');
  String get deleteAll => translate('delete_all');
  String get emptyTrash => translate('empty_trash');
  String get confirmEmptyTrash => translate('confirm_empty_trash');
  String get auditLog => translate('audit_log');
  String get action => translate('action');
  String get entity => translate('entity');
  String get entityId => translate('entity_id');
  String get oldData => translate('old_data');
  String get newData => translate('new_data');
  String get ipAddress => translate('ip_address');
  String get userAgent => translate('user_agent');
  String get created => translate('created');
  String get updated => translate('updated');
  String get deleted => translate('deleted');
  String get restored => translate('restored');
  String get exported => translate('exported');
  String get printed => translate('printed');
  String get shared => translate('shared');
  String get loggedIn => translate('logged_in');
  String get loggedOut => translate('logged_out');
  String get passwordChanged => translate('password_changed');
  String get profileUpdated => translate('profile_updated');
  String get settingsUpdated => translate('settings_updated');
  String get language => translate('language');
  String get arabic => translate('arabic');
  String get english => translate('english');
  String get theme => translate('theme');
  String get light => translate('light');
  String get dark => translate('dark');
  String get system => translate('system');
  String get notificationsEnabled => translate('notifications_enabled');
  String get soundEnabled => translate('sound_enabled');
  String get vibrationEnabled => translate('vibration_enabled');
  String get autoSync => translate('auto_sync');
  String get syncInterval => translate('sync_interval');
  String get offlineMode => translate('offline_mode');
  String get dataUsage => translate('data_usage');
  String get storage => translate('storage');
  String get cache => translate('cache');
  String get clearCache => translate('clear_cache');
  String get about => translate('about');
  String get version => translate('version');
  String get privacyPolicy => translate('privacy_policy');
  String get termsOfService => translate('terms_of_service');
  String get contactUs => translate('contact_us');
  String get rateApp => translate('rate_app');
  String get shareApp => translate('share_app');
  String get help => translate('help');
  String get faq => translate('faq');
  String get tutorial => translate('tutorial');
  String get feedback => translate('feedback');
  String get reportBug => translate('report_bug');
  String get requestFeature => translate('request_feature');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['ar', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
