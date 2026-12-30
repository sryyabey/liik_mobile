// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get dashboardReviewAiChanges =>
      'مراجعة تغييرات الذكاء الاصطناعي (المتصفح)';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get facebookLogin => 'المتابعة باستخدام Facebook';

  @override
  String get googleLogin => 'المتابعة باستخدام Google';

  @override
  String get onboardTitle1 => 'عالمك.\nفي رابط واحد.';

  @override
  String get onboardDesc1 =>
      'اجمع روابطك وخدماتك وكل ما يعبّر عنك في صفحتك على Liik.';

  @override
  String get onboardTitle2 => 'موعدك القادم.\nعلى بُعد لمسة.';

  @override
  String get onboardDesc2 =>
      'شارك أوقات توفرك ودع الزوار يختارون الوقت المناسب، بينما تركز على يومك.';

  @override
  String get onboardTitle3 => 'عرّف بنفسك.\nوابنِ علاقات جديدة.';

  @override
  String get onboardDesc3 =>
      'أنشئ صفحة تعبّر عنك وشارك رابطها وتواصل مع أشخاص جدد.';

  @override
  String get menuTitle => 'القائمة';

  @override
  String get myLinks => 'روابطي';

  @override
  String get customersTitle => 'عملائي';

  @override
  String get customersSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String customersLoadFailedStatus(Object status) {
    return 'تعذّر تحميل العملاء (HTTP $status).';
  }

  @override
  String customersLoadFailed(Object error) {
    return 'تعذّر تحميل العملاء: $error';
  }

  @override
  String get customersSearchHint =>
      'البحث بالاسم أو الهاتف أو البريد الإلكتروني';

  @override
  String get customersRetry => 'إعادة المحاولة';

  @override
  String get customersEmpty => 'لا يوجد عملاء حتى الآن.';

  @override
  String get customersLoadMore => 'تحميل المزيد';

  @override
  String get customersRefresh => 'تحديث';

  @override
  String get customersAdd => 'إضافة عميل';

  @override
  String get customersEdit => 'تعديل بيانات العميل';

  @override
  String get customersAddSubtitle => 'إضافة عميل جديد';

  @override
  String get customersEditSubtitle => 'تعديل بيانات العميل';

  @override
  String get customersDelete => 'حذف';

  @override
  String get customersDeleteConfirmTitle => 'حذف العميل؟';

  @override
  String get customersDeleteConfirmBody => 'هل أنت متأكد من حذف هذا العميل؟';

  @override
  String get customersCancel => 'إلغاء';

  @override
  String get customersSave => 'حفظ';

  @override
  String get customersSaving => 'جارٍ الحفظ…';

  @override
  String get customersName => 'الاسم الكامل';

  @override
  String get customersPhone => 'رقم الهاتف';

  @override
  String get customersEmail => 'البريد الإلكتروني';

  @override
  String get customersAddress => 'العنوان';

  @override
  String get customersNotes => 'ملاحظات';

  @override
  String get contactsPhoneOptional => 'رقم الهاتف (اختياري)';

  @override
  String get contactsEmailOptional => 'البريد الإلكتروني (اختياري)';

  @override
  String get contactsReuseSuccess => 'تم اختيار عميل مسجل.';

  @override
  String get customersValidation => 'الاسم الكامل مطلوب.';

  @override
  String get customersCreateSuccess => 'تمت إضافة العميل.';

  @override
  String get customersUpdateSuccess => 'تم تحديث بيانات العميل.';

  @override
  String customersSaveFailedStatus(Object status) {
    return 'تعذّر الحفظ (HTTP $status).';
  }

  @override
  String customersSaveFailed(Object error) {
    return 'تعذّر الحفظ: $error';
  }

  @override
  String get customersDeleteSuccess => 'تم حذف العميل.';

  @override
  String customersDeleteFailedStatus(Object status) {
    return 'تعذّر حذف العميل (HTTP $status).';
  }

  @override
  String customersDeleteFailed(Object error) {
    return 'تعذّر حذف العميل: $error';
  }

  @override
  String get customersAppointments => 'المواعيد';

  @override
  String get customersNoAppointments => 'لا توجد مواعيد لهذا العميل.';

  @override
  String customersAppointmentsLoadFailedStatus(Object status) {
    return 'تعذّر تحميل المواعيد (HTTP $status).';
  }

  @override
  String customersAppointmentsLoadFailed(Object error) {
    return 'تعذّر تحميل المواعيد: $error';
  }

  @override
  String get customersCreateAppointment => 'إضافة موعد';

  @override
  String get customersAppointmentDate => 'التاريخ';

  @override
  String get customersAppointmentTime => 'الوقت';

  @override
  String get customersAppointmentNote => 'ملاحظة';

  @override
  String get customersAppointmentNoteHint => 'أضف ملاحظة للموعد…';

  @override
  String customersEmptyForLetter(Object letter) {
    return 'لم يتم العثور على عملاء تبدأ أسماؤهم بحرف «$letter».';
  }

  @override
  String get customersFirstAppointment => 'هل هذا هو الموعد الأول؟';

  @override
  String get customersNoSms => 'عدم إرسال رسالة نصية';

  @override
  String get customersNoReminder => 'عدم إرسال تذكير';

  @override
  String get customersCreateAppointmentSuccess => 'تم إنشاء الموعد.';

  @override
  String get customersCreateAppointmentFailed => 'تعذّر إنشاء الموعد.';

  @override
  String get themes => 'القوالب';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get support => 'الدعم';

  @override
  String get exit => 'تسجيل الخروج';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get dashboardHeroSubtitle => 'أدر روابطك ومواعيدك من مكان واحد.';

  @override
  String get dashboardQuickActions => 'إجراءات سريعة';

  @override
  String get dashboardMenuMain => 'القائمة الرئيسية';

  @override
  String get dashboardMenuManagement => 'الإدارة';

  @override
  String get dashboardDrawerSubtitle => 'أدر مواعيدك وعملاءك هنا';

  @override
  String get dashboardTopClicks => 'إجمالي النقرات';

  @override
  String get dashboardRemainingSms => 'الرسائل النصية المتبقية';

  @override
  String get dashboardBioPage => 'صفحتك الشخصية';

  @override
  String get dashboardLinkCopied => 'تم نسخ الرابط.';

  @override
  String get dashboardShare => 'مشاركة';

  @override
  String get dashboardDownload => 'تنزيل';

  @override
  String get dashboardQr => 'رمز QR';

  @override
  String get dashboardPackageInfo => 'تفاصيل الباقة';

  @override
  String get dashboardPackageName => 'اسم الباقة';

  @override
  String get dashboardStart => 'البداية';

  @override
  String get dashboardEnd => 'النهاية';

  @override
  String get dashboardDailyClicks => 'النقرات اليومية';

  @override
  String get dashboardTopLinks => 'الروابط الأكثر نقرًا';

  @override
  String get dashboardNoClicks => 'لا توجد بيانات نقرات حتى الآن.';

  @override
  String get dashboardNoLinkClicks => 'لم تُسجّل نقرات على الروابط بعد.';

  @override
  String get dashboardTodayAppointments => 'مواعيد اليوم';

  @override
  String dashboardTodayCount(Object count) {
    return 'عدد مواعيد اليوم: $count';
  }

  @override
  String get dashboardNoAppointmentsData => 'لا تتوفر بيانات مواعيد اليوم.';

  @override
  String get dashboardNoAppointments => 'لا توجد مواعيد اليوم.';

  @override
  String dashboardCustomerFallback(Object id) {
    return 'العميل رقم $id';
  }

  @override
  String get dashboardCalendar => 'التقويم';

  @override
  String get dashboardAppointments => 'المواعيد';

  @override
  String get dashboardHome => 'الرئيسية';

  @override
  String get dashboardWeeklyCalendar => 'التقويم الأسبوعي';

  @override
  String get dashboardSmsPacks => 'بريميوم';

  @override
  String get dashboardOrders => 'الطلبات';

  @override
  String get dashboardWorkingHours => 'ساعات العمل';

  @override
  String get dashboardSmsTemplates => 'قوالب الرسائل النصية';

  @override
  String get dashboardRetry => 'إعادة المحاولة';

  @override
  String get dashboardNoInternet => 'يُرجى التحقق من اتصالك بالإنترنت.';

  @override
  String get dashboardSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String dashboardLoadFailedWithStatus(Object status) {
    return 'تعذّر تحميل لوحة التحكم (HTTP $status).';
  }

  @override
  String dashboardLoadFailed(Object error) {
    return 'تعذّر تحميل لوحة التحكم: $error';
  }

  @override
  String get dashboardQrTitle => 'رمز QR لصفحتك';

  @override
  String dashboardShareFailed(Object error) {
    return 'تعذّرت المشاركة: $error';
  }

  @override
  String dashboardQrDownloadFailed(Object error) {
    return 'تعذّر تنزيل رمز QR: $error';
  }

  @override
  String get dashboardLinkOpenFailed => 'تعذّر فتح الرابط.';

  @override
  String get dashboardWhatsAppFailed => 'تعذّر فتح WhatsApp.';

  @override
  String dashboardWhatsAppFailedWithError(Object error) {
    return 'تعذّر فتح WhatsApp: $error';
  }

  @override
  String get dashboardShareBio => 'رابط صفحتي على Liik';

  @override
  String get dashboardWhatsappSupport => 'الدعم عبر WhatsApp';

  @override
  String get appointmentManagement => 'إدارة المواعيد';

  @override
  String get appointmentSubtitle =>
      'تابع مواعيدك اليومية وأضف مواعيد جديدة بسهولة.';

  @override
  String get refresh => 'تحديث';

  @override
  String get today => 'اليوم';

  @override
  String get total => 'الإجمالي';

  @override
  String get quickAppointment => 'إضافة موعد';

  @override
  String get showFilter => 'تصفية';

  @override
  String get hideFilter => 'إخفاء عوامل التصفية';

  @override
  String get refreshList => 'تحديث القائمة';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusConfirmed => 'مؤكد';

  @override
  String get statusRescheduled => 'أُعيدت جدولته';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get statusNoShow => 'لم يحضر العميل';

  @override
  String get customerPreview => 'عرض بيانات العميل';

  @override
  String get recentAppointments => 'المواعيد الأخيرة';

  @override
  String get reschedule => 'إعادة الجدولة';

  @override
  String get date => 'التاريخ';

  @override
  String get timeSelect => 'اختر الوقت';

  @override
  String get note => 'ملاحظة';

  @override
  String get disableSms => 'تعطيل الرسائل النصية';

  @override
  String get smsOffForAppointment => 'الرسائل النصية معطّلة لهذا الموعد.';

  @override
  String get disableReminder => 'تعطيل التذكير';

  @override
  String get reminderOffForAppointment => 'إشعار التذكير معطّل لهذا الموعد.';

  @override
  String get rescheduleAppointment => 'إعادة جدولة الموعد';

  @override
  String get editAppointment => 'تعديل الموعد';

  @override
  String get status => 'الحالة';

  @override
  String get save => 'حفظ';

  @override
  String get quickAppointmentTitle => 'إضافة موعد';

  @override
  String get quickAppointmentSubtitle =>
      'أدخل بيانات العميل والموعد في شاشة واحدة واحفظها بسهولة.';

  @override
  String get customerInfo => 'بيانات العميل';

  @override
  String get appointmentInfo => 'بيانات الموعد';

  @override
  String get getAvailableTimes => 'عرض الأوقات المتاحة';

  @override
  String get setWorkingHours => 'تحديد ساعات العمل';

  @override
  String get sendSms => 'إرسال رسالة نصية';

  @override
  String get doNotSendSms => 'عدم إرسال رسالة نصية';

  @override
  String get sendReminder => 'إرسال تذكير';

  @override
  String get doNotSendReminder => 'عدم إرسال تذكير';

  @override
  String get googleLoginButton => 'تسجيل الدخول باستخدام Google';

  @override
  String get googleConnecting => 'جارٍ الاتصال…';

  @override
  String get createAccountEmail => 'إنشاء حساب بالبريد الإلكتروني';

  @override
  String get appearanceTitle => 'المظهر';

  @override
  String get appointmentsListTab => 'القائمة';

  @override
  String get appointmentsTitle => 'المواعيد';

  @override
  String get appointmentsEmpty => 'لا توجد مواعيد حتى الآن.';

  @override
  String appointmentsCountLabel(Object count) {
    return 'عدد السجلات: $count';
  }

  @override
  String get appointmentsFilterSubtitle =>
      'التصفية حسب العميل والتاريخ والنطاق الزمني';

  @override
  String get appointmentsPackageRequired =>
      'تتطلب إدارة المواعيد باقة أو اشتراكًا نشطًا. هذا التحقق منفصل عن إرسال الرسائل النصية؛ ولا يُخصم من رصيد الرسائل إلا عند إرسال رسالة أو تذكير فعليًا.';

  @override
  String get appointmentsSessionMissingLogin =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String appointmentsCountriesFetchFailedStatus(Object status) {
    return 'تعذّر تحميل الدول (HTTP $status).';
  }

  @override
  String appointmentsCountriesFetchFailed(Object error) {
    return 'تعذّر تحميل الدول: $error';
  }

  @override
  String appointmentsStatusesFetchFailedStatus(Object status) {
    return 'تعذّر تحميل الحالات (HTTP $status).';
  }

  @override
  String appointmentsStatusesFetchFailed(Object error) {
    return 'تعذّر تحميل الحالات: $error';
  }

  @override
  String get appointmentsInvalidStartTime =>
      'وقت البداية غير صحيح. استخدم التنسيق HH:MM';

  @override
  String get appointmentsInvalidEndTime =>
      'وقت النهاية غير صحيح. استخدم التنسيق HH:MM';

  @override
  String get appointmentsRequiredFields =>
      'الاسم واسم العائلة والتاريخ والوقت مطلوبة.';

  @override
  String get appointmentsSelectAvailableTime => 'يُرجى اختيار وقت متاح.';

  @override
  String get appointmentsCreateSuccess => 'تم إنشاء الموعد.';

  @override
  String appointmentsCreateFailedStatus(Object status) {
    return 'تعذّر إنشاء الموعد (HTTP $status).';
  }

  @override
  String appointmentsCreateFailed(Object error) {
    return 'تعذّر إنشاء الموعد: $error';
  }

  @override
  String get appointmentsEnterDateFirst => 'أدخل التاريخ أولًا.';

  @override
  String appointmentsSlotsFetchFailedStatus(Object status) {
    return 'تعذّر تحميل الفترات الزمنية (HTTP $status).';
  }

  @override
  String appointmentsSlotsFetchFailed(Object error) {
    return 'تعذّر تحميل الفترات الزمنية: $error';
  }

  @override
  String get appointmentsDateTimeRequired => 'التاريخ والوقت مطلوبان.';

  @override
  String get appointmentsUpdateSuccess => 'تم تحديث الموعد.';

  @override
  String appointmentsUpdateFailedStatus(Object status) {
    return 'تعذّر تحديث الموعد (HTTP $status).';
  }

  @override
  String appointmentsUpdateFailed(Object error) {
    return 'تعذّر تحديث الموعد: $error';
  }

  @override
  String get appointmentsStatusMissing => 'لم يتم العثور على حالة الموعد.';

  @override
  String get appointmentsRebookSuccess => 'تم إنشاء موعد جديد.';

  @override
  String get appointmentsInfoMissing => 'لم يتم العثور على بيانات الموعد.';

  @override
  String appointmentsInfoFetchFailedStatus(Object status) {
    return 'تعذّر تحميل البيانات (HTTP $status).';
  }

  @override
  String appointmentsInfoFetchFailed(Object error) {
    return 'تعذّر تحميل البيانات: $error';
  }

  @override
  String get appointmentsNoRecords => 'لم يتم العثور على سجلات.';

  @override
  String get appointmentsClose => 'إغلاق';

  @override
  String get appointmentsClear => 'مسح';

  @override
  String get appointmentsCountry => 'الدولة';

  @override
  String get appointmentsSelectCountry => 'اختر الدولة';

  @override
  String get appointmentsFieldName => 'الاسم';

  @override
  String get appointmentsFieldNameHint => 'مثلًا: أحمد';

  @override
  String get appointmentsFieldLastName => 'اسم العائلة';

  @override
  String get appointmentsFieldLastNameHint => 'مثلًا: العلي';

  @override
  String get appointmentsFieldNameFilterHint => 'اسم العميل';

  @override
  String get appointmentsFieldLastNameFilterHint => 'اسم عائلة العميل';

  @override
  String get appointmentsFieldPhone => 'رقم الهاتف';

  @override
  String get appointmentsFieldPhoneHint => 'مثلًا: 5554443322';

  @override
  String get appointmentsFieldEmailHint => 'اختياري';

  @override
  String get appointmentsStatusSelectHint => 'اختر الحالة';

  @override
  String get appointmentsStartDate => 'تاريخ البداية';

  @override
  String get appointmentsEndDate => 'تاريخ النهاية';

  @override
  String get appointmentsStartTime => 'وقت البداية';

  @override
  String get appointmentsEndTime => 'وقت النهاية';

  @override
  String get appointmentsBuyPackage => 'شراء باقة';

  @override
  String get appointmentsFirstAppointment => 'هل هذا هو الموعد الأول؟';

  @override
  String get appointmentsReminderDisableTitle => 'عدم إرسال تذكير';

  @override
  String get appointmentsSubmitting => 'جارٍ الإرسال…';

  @override
  String get appointmentsCustomerPreviewTooltip => 'عرض بيانات العميل';

  @override
  String get appointmentsRebookTooltip => 'حجز موعد جديد';

  @override
  String get appointmentsEditTooltip => 'تعديل';

  @override
  String get appointmentsHomeTooltip => 'الرئيسية';

  @override
  String get iosSmsPurchaseRestrictionMessage =>
      'شراء باقات الرسائل النصية غير مدعوم في تطبيق iOS وفقًا لسياسات App Store.\nيمكن إتمام الشراء عبر الموقع الإلكتروني.';

  @override
  String appointmentsFetchFailedStatus(Object status) {
    return 'تعذّر تحميل المواعيد (HTTP $status).';
  }

  @override
  String appointmentsFetchFailed(Object error) {
    return 'تعذّر تحميل المواعيد: $error';
  }

  @override
  String get calendarSessionMissing => 'لم يتم العثور على الجلسة.';

  @override
  String calendarFetchFailedStatus(Object status) {
    return 'تعذّر تحميل التقويم الأسبوعي (HTTP $status).';
  }

  @override
  String calendarFetchFailed(Object error) {
    return 'تعذّر تحميل التقويم الأسبوعي: $error';
  }

  @override
  String get calendarUnexpected => 'تنسيق الاستجابة غير متوقع.';

  @override
  String get calendarClosed => 'غير متاح';

  @override
  String get calendarCustomer => 'العميل';

  @override
  String get calendarWorkingHoursPrompt => 'يُرجى تحديد ساعات عملك.';

  @override
  String get calendarWorkingHoursButton => 'تحديد ساعات العمل';

  @override
  String get calendarSessionExpired =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String get calendarTitle => 'التقويم الأسبوعي';

  @override
  String get calendarPrev => 'السابق';

  @override
  String get calendarToday => 'اليوم';

  @override
  String get calendarNext => 'التالي';

  @override
  String get calendarLoading => 'جارٍ التحميل…';

  @override
  String get calendarNoData => 'لا توجد بيانات لهذا الأسبوع.';

  @override
  String calendarSlotsFilled(Object booked, Object total) {
    return 'الفترات المحجوزة: $booked من $total';
  }

  @override
  String get calendarAddAppointment => 'إضافة موعد';

  @override
  String get calendarGuideTitle => 'دليل الاستخدام';

  @override
  String get calendarPerson => 'العميل';

  @override
  String get calendarExistingPerson => 'عميل مسجل';

  @override
  String get calendarNewPerson => 'عميل جديد';

  @override
  String get calendarSelectPerson => 'يُرجى اختيار عميل';

  @override
  String get calendarDateTimeSection => 'التاريخ والوقت';

  @override
  String get calendarNoteHint => 'أضف ملاحظة…';

  @override
  String get calendarSlotBusy => 'الفترة الزمنية المحددة محجوزة.';

  @override
  String get appointmentsConsecutiveSlotsUnavailable =>
      'لا توجد فترات متتالية متاحة. يُرجى اختيار وقت آخر.';

  @override
  String get commonForbiddenAction => 'ليست لديك صلاحية لتنفيذ هذا الإجراء.';

  @override
  String get commonHolidayDateUnavailable => 'التاريخ المحدد يقع خلال إجازة.';

  @override
  String get calendarCustomerInfoMissing => 'لم يتم العثور على بيانات العميل.';

  @override
  String get calendarAppointmentInfoMissing =>
      'لم يتم العثور على بيانات الموعد.';

  @override
  String get calendarAppointmentStatusMissing =>
      'لم يتم العثور على حالة الموعد.';

  @override
  String get calendarActionNew => 'جديد';

  @override
  String get calendarActionEdit => 'تعديل';

  @override
  String get calendarFetchAvailableSlots => 'عرض الفترات المتاحة';

  @override
  String get calendarDateHint => 'اختر من التقويم';

  @override
  String get calendarTimeSlotHint => 'اختر فترة زمنية';

  @override
  String get calendarSelectDateFirst => 'اختر التاريخ أولًا.';

  @override
  String get calendarDateTimeRequired => 'التاريخ والوقت مطلوبان.';

  @override
  String get calendarCreateSuccess => 'تم إنشاء موعد جديد.';

  @override
  String get calendarUpdateSuccess => 'تم تحديث الموعد.';

  @override
  String get calendarCreateFailed => 'تعذّر إنشاء الموعد';

  @override
  String get calendarUpdateFailed => 'تعذّر تحديث الموعد';

  @override
  String get dayMonShort => 'الاثنين';

  @override
  String get dayTueShort => 'الثلاثاء';

  @override
  String get dayWedShort => 'الأربعاء';

  @override
  String get dayThuShort => 'الخميس';

  @override
  String get dayFriShort => 'الجمعة';

  @override
  String get daySatShort => 'السبت';

  @override
  String get daySunShort => 'الأحد';

  @override
  String get dayMonFull => 'الاثنين';

  @override
  String get dayTueFull => 'الثلاثاء';

  @override
  String get dayWedFull => 'الأربعاء';

  @override
  String get dayThuFull => 'الخميس';

  @override
  String get dayFriFull => 'الجمعة';

  @override
  String get daySatFull => 'السبت';

  @override
  String get daySunFull => 'الأحد';

  @override
  String get calendarTimeLabel => 'الوقت';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileSaved => 'تم حفظ الملف الشخصي.';

  @override
  String get profileSaveError => 'تعذّر حفظ الملف الشخصي.';

  @override
  String get profileSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String profileFetchFailedStatus(Object status) {
    return 'تعذّر تحميل الملف الشخصي (HTTP $status).';
  }

  @override
  String profileFetchFailed(Object error) {
    return 'تعذّر تحميل الملف الشخصي: $error';
  }

  @override
  String get profileAvatarTooLarge =>
      'يجب أن يكون حجم الصورة الشخصية أقل من 3 ميغابايت.';

  @override
  String get profileAvatarInvalidFormat =>
      'يُرجى رفع صورة بصيغة JPG أو PNG أو WEBP.';

  @override
  String profileAvatarPrepareFailed(Object error) {
    return 'تعذّر تجهيز الصورة الشخصية: $error';
  }

  @override
  String get profileUpdateFailedGeneric => 'تعذّر التحديث.';

  @override
  String profileUpdateFailed(Object error) {
    return 'تعذّر تحديث الملف الشخصي: $error';
  }

  @override
  String get profilePasswordMismatch =>
      'كلمة المرور الجديدة وتأكيدها غير متطابقين.';

  @override
  String get profilePasswordUpdated => 'تم تحديث كلمة المرور.';

  @override
  String get profilePasswordUpdateFailed => 'تعذّر تحديث كلمة المرور.';

  @override
  String profilePasswordUpdateFailedWithError(Object error) {
    return 'تعذّر تحديث كلمة المرور: $error';
  }

  @override
  String get profileAvatarUpload => 'رفع صورة شخصية';

  @override
  String get profileNameMissing => 'لم يُحدّد الاسم';

  @override
  String get profileUsernamePlaceholder => '@user';

  @override
  String get profileInfoTitle => 'بيانات الملف الشخصي';

  @override
  String get profileFieldName => 'الاسم';

  @override
  String get profileFieldUsername => 'اسم المستخدم';

  @override
  String get profileFieldDescription => 'الوصف';

  @override
  String get profileFieldFooter => 'نص أسفل الصفحة';

  @override
  String get profileSeoSectionTitle => 'تحسين الظهور في محركات البحث';

  @override
  String get profileSeoSubtitle => 'العنوان والوصف والكلمات المفتاحية';

  @override
  String get profileSeoTitleLabel => 'العنوان';

  @override
  String get profileSeoDescriptionLabel => 'الوصف';

  @override
  String get profileSeoKeywordsLabel => 'الكلمات المفتاحية';

  @override
  String get profileSaving => 'جارٍ الحفظ…';

  @override
  String get profilePasswordSectionTitle => 'تحديث كلمة المرور';

  @override
  String get profilePasswordUpdatedSubtitle => 'تم التحديث بنجاح';

  @override
  String get profileCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get profileNewPassword => 'كلمة المرور الجديدة';

  @override
  String get profileConfirmPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get profileChangePasswordSaving => 'جارٍ الإرسال…';

  @override
  String get profileChangePasswordButton => 'تحديث كلمة المرور';

  @override
  String profileSmsCount(Object count) {
    return 'الرسائل النصية: $count';
  }

  @override
  String get myLinksTitle => 'روابطي';

  @override
  String get myLinksNewLink => 'رابط جديد';

  @override
  String get myLinksSearchType => 'البحث في أنواع الروابط';

  @override
  String get myLinksNoResults => 'لم يتم العثور على نتائج';

  @override
  String get myLinksLinkType => 'نوع الرابط';

  @override
  String get myLinksTypeMissing =>
      'لم يتم العثور على أنواع روابط. يُرجى مراجعة الإعدادات.';

  @override
  String get myLinksTitleLabel => 'العنوان';

  @override
  String get myLinksUrlLabel => 'عنوان الرابط';

  @override
  String get myLinksColorLabel => 'اللون';

  @override
  String get myLinksColorMissing => 'لم يتم العثور على قائمة الألوان.';

  @override
  String get myLinksAddLink => 'إضافة رابط';

  @override
  String get myLinksSaving => 'جارٍ الحفظ…';

  @override
  String get myLinksCreateRequired =>
      'يلزم رمز المصادقة ونوع الرابط ولونه لإضافة الرابط.';

  @override
  String get myLinksCreateSuccess => 'تمت إضافة الرابط.';

  @override
  String get myLinksCreateFailed => 'تعذّرت إضافة الرابط.';

  @override
  String get myLinksCreateError => 'حدث خطأ أثناء إضافة الرابط.';

  @override
  String get myLinksTokenMissing => 'لم يتم العثور على رمز المصادقة.';

  @override
  String get myLinksDeleteSuccess => 'تم حذف الرابط.';

  @override
  String get myLinksDeleteFailed => 'تعذّر حذف الرابط.';

  @override
  String get myLinksDeleteError => 'حدث خطأ أثناء حذف الرابط.';

  @override
  String get myLinksUpdateSuccess => 'تم تحديث الرابط.';

  @override
  String get myLinksUpdateFailed => 'تعذّر تحديث الرابط.';

  @override
  String get myLinksUpdateError => 'حدث خطأ أثناء تحديث الرابط.';

  @override
  String get myLinksEditTitle => 'تعديل الرابط';

  @override
  String get myLinksUpdateButton => 'تحديث';

  @override
  String myLinksTypeFallback(Object id) {
    return 'النوع رقم $id';
  }

  @override
  String myLinksColorFallback(Object id) {
    return 'اللون رقم $id';
  }

  @override
  String get myLinksNoLinksTitle => 'لا توجد روابط حتى الآن';

  @override
  String get myLinksNoLinksSubtitle => 'ابدأ بإضافة رابط جديد';

  @override
  String get myLinksDebugTitle => 'بيانات غير مكتملة';

  @override
  String get myLinksDebugSubtitle => 'لم تُرجع واجهة API القوائم المتوقعة';

  @override
  String get myLinksDebugNoLinks => '⚠️ لم تُرجع واجهة API أي روابط.';

  @override
  String get myLinksDebugNoTypes => '⚠️ قائمة أنواع الروابط فارغة.';

  @override
  String get myLinksDebugNoColors => '⚠️ قائمة الألوان فارغة.';

  @override
  String get myLinksOrderSaving => 'جارٍ حفظ الترتيب…';

  @override
  String get myLinksShowForm => 'إضافة رابط جديد';

  @override
  String get myLinksHideForm => 'إخفاء النموذج';

  @override
  String get themesTitle => 'القوالب';

  @override
  String get themesSessionMissing => 'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String get themesSessionExpired =>
      'انتهت صلاحية جلستك. يُرجى تسجيل الدخول مجددًا.';

  @override
  String themesLoadFailed(Object error) {
    return 'تعذّر تحميل القوالب: $error';
  }

  @override
  String get themesPreviewError => 'حدثت مشكلة أثناء تحميل المعاينة.';

  @override
  String get themesSelectTheme => 'يُرجى اختيار قالب.';

  @override
  String get themesSaveSuccess => 'تم تحديث القالب.';

  @override
  String themesSaveFailedStatus(Object status) {
    return 'تعذّر تحديث القالب (HTTP $status).';
  }

  @override
  String themesSaveError(Object error) {
    return 'حدث خطأ أثناء حفظ القالب: $error';
  }

  @override
  String get themesRefreshTooltip => 'تحديث';

  @override
  String get themesRetry => 'إعادة المحاولة';

  @override
  String get themesListTitle => 'القوالب';

  @override
  String get themesNoThemes => 'لا توجد قوالب متاحة.';

  @override
  String get themesLivePreview => 'معاينة مباشرة';

  @override
  String get themesSaving => 'جارٍ الحفظ…';

  @override
  String get themesSaveButton => 'حفظ القالب';

  @override
  String get themesPreviewPlaceholder => 'اختر قالبًا لمعاينته.';

  @override
  String get themesFallbackName => 'قالب';

  @override
  String get smsPacksTitle => 'باقات الرسائل النصية';

  @override
  String get smsPacksSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String get smsPacksSessionExpired =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String smsPacksLoadFailedStatus(Object status) {
    return 'تعذّر تحميل الباقات (HTTP $status).';
  }

  @override
  String smsPacksLoadFailed(Object error) {
    return 'تعذّر تحميل الباقات: $error';
  }

  @override
  String smsPacksCountriesFailedStatus(Object status) {
    return 'تعذّر تحميل الدول (HTTP $status).';
  }

  @override
  String smsPacksCountriesFailed(Object error) {
    return 'تعذّر تحميل الدول: $error';
  }

  @override
  String smsPacksCitiesFailedStatus(Object status) {
    return 'تعذّر تحميل المدن (HTTP $status).';
  }

  @override
  String smsPacksCitiesFailed(Object error) {
    return 'تعذّر تحميل المدن: $error';
  }

  @override
  String smsPacksDistrictsFailedStatus(Object status) {
    return 'تعذّر تحميل المناطق (HTTP $status).';
  }

  @override
  String smsPacksDistrictsFailed(Object error) {
    return 'تعذّر تحميل المناطق: $error';
  }

  @override
  String smsPacksAddressesFailedStatus(Object status) {
    return 'تعذّر تحميل العناوين (HTTP $status).';
  }

  @override
  String smsPacksAddressesFailed(Object error) {
    return 'تعذّر تحميل العناوين: $error';
  }

  @override
  String get smsPacksContentMissing => 'لم يتم العثور على المحتوى.';

  @override
  String get smsPacksContract => 'الاتفاقية';

  @override
  String get smsPacksClose => 'إغلاق';

  @override
  String get smsPacksFeatures => 'المزايا';

  @override
  String get smsPacksPlanMonthly => 'شهري';

  @override
  String get smsPacksPlanAnnual => 'سنوي';

  @override
  String get smsPacksSelectPack => 'يُرجى اختيار باقة.';

  @override
  String get smsPacksSelectCountry => 'يُرجى اختيار الدولة.';

  @override
  String get smsPacksSelectCity => 'يُرجى اختيار المدينة.';

  @override
  String get smsPacksSelectDistrict => 'يُرجى اختيار المنطقة.';

  @override
  String get smsPacksNameRequired => 'الاسم مطلوب.';

  @override
  String get smsPacksLastNameRequired => 'اسم العائلة مطلوب.';

  @override
  String get smsPacksPhoneRequired => 'رقم الهاتف مطلوب.';

  @override
  String get smsPacksAddressRequired => 'العنوان مطلوب.';

  @override
  String get smsPacksAgreementRequired => 'يجب الموافقة على اتفاقية الشراء.';

  @override
  String get smsPacksPurchaseSuccess =>
      'تم إنشاء الطلب. جارٍ الانتقال إلى الدفع.';

  @override
  String smsPacksPurchaseFailedStatus(Object status) {
    return 'تعذّر الشراء (HTTP $status).';
  }

  @override
  String smsPacksPurchaseError(Object error) {
    return 'حدث خطأ أثناء الشراء: $error';
  }

  @override
  String get smsPacksPaymentStartInvalid =>
      'تعذّر فتح صفحة الدفع بسبب استجابة غير صالحة.';

  @override
  String smsPacksPaymentStartFailedStatus(Object status) {
    return 'تعذّر بدء الدفع (HTTP $status).';
  }

  @override
  String smsPacksPaymentStartError(Object error) {
    return 'حدث خطأ أثناء بدء الدفع: $error';
  }

  @override
  String get smsPacksPaymentPending => 'جارٍ تأكيد الدفع. يُرجى الانتظار.';

  @override
  String get smsPacksPaymentVerify403 => 'تعذّر التحقق من الدفع (403).';

  @override
  String get smsPacksPaymentVerify404 => 'لم يتم العثور على العملية (404).';

  @override
  String smsPacksPaymentVerifyFailedStatus(Object status) {
    return 'تعذّر التحقق من الدفع (HTTP $status).';
  }

  @override
  String smsPacksPaymentVerifyError(Object error) {
    return 'تعذّر التحقق من الدفع: $error';
  }

  @override
  String get smsPacksPaymentSuccessTitle => 'تم الدفع بنجاح';

  @override
  String get smsPacksPaymentPendingTitle => 'الدفع قيد الانتظار';

  @override
  String get smsPacksPaymentFailedTitle => 'تعذّر الدفع';

  @override
  String get smsPacksPaymentLabel => 'الدفع';

  @override
  String get smsPacksPackLabel => 'الباقة';

  @override
  String get smsPacksTypeLabel => 'النوع';

  @override
  String get smsPacksAmountLabel => 'المبلغ';

  @override
  String get smsPacksInvoiceLabel => 'رقم الفاتورة';

  @override
  String get smsPacksPaymentVerifying => 'جارٍ التحقق من الدفع…';

  @override
  String get smsPacksGoHome => 'الانتقال إلى الرئيسية';

  @override
  String get smsPacksRetry => 'إعادة المحاولة';

  @override
  String get smsPacksStepPack => 'الباقة';

  @override
  String get smsPacksStepInfo => 'البيانات';

  @override
  String get smsPacksStepSummary => 'الملخص';

  @override
  String get smsPacksStepPayment => 'الدفع';

  @override
  String get smsPacksNext => 'التالي';

  @override
  String get smsPacksBack => 'رجوع';

  @override
  String get smsPacksBuy => 'شراء';

  @override
  String get smsPacksDetails => 'عرض المزايا';

  @override
  String get smsPacksSelectButton => 'اختيار الباقة';

  @override
  String get smsPacksSelected => 'محدد';

  @override
  String get smsPacksRefresh => 'تحديث';

  @override
  String get smsPacksSavedAddresses => 'العناوين المحفوظة';

  @override
  String get smsPacksNewAddress => 'عنوان جديد';

  @override
  String get smsPacksAddressTitle => 'اسم العنوان';

  @override
  String get smsPacksFirstName => 'الاسم';

  @override
  String get smsPacksLastName => 'اسم العائلة';

  @override
  String get smsPacksCompany => 'الشركة (اختياري)';

  @override
  String get smsPacksEmail => 'البريد الإلكتروني';

  @override
  String get smsPacksCountry => 'الدولة';

  @override
  String get smsPacksCity => 'المدينة';

  @override
  String get smsPacksDistrict => 'المنطقة';

  @override
  String get smsPacksPhone => 'رقم الهاتف';

  @override
  String get smsPacksIdentity => 'رقم الهوية (اختياري)';

  @override
  String get smsPacksTaxNumber => 'الرقم الضريبي (اختياري)';

  @override
  String get smsPacksTaxOffice => 'مكتب الضرائب';

  @override
  String get smsPacksAddress => 'العنوان';

  @override
  String get smsPacksPaymentMethod => 'طريقة الدفع';

  @override
  String get smsPacksNote => 'ملاحظة';

  @override
  String get smsPacksNoteHint => 'ملاحظات أو طلبات خاصة لإضافتها إلى الفاتورة';

  @override
  String get smsPacksAgreementTitle => 'لقد قرأت اتفاقية الشراء وأوافق عليها.';

  @override
  String get smsPacksPaymentSecurityNote =>
      'تُشترى الاشتراكات بأمان من تطبيق Liik عبر App Store أو Google Play.';

  @override
  String get smsPacksSummaryTitle => 'ملخص الشراء';

  @override
  String get smsPacksSummaryPurchaseInfo => 'بيانات الشراء';

  @override
  String get smsPacksSmsLabel => 'الرسائل النصية';

  @override
  String get smsPacksCompanyLabel => 'الشركة';

  @override
  String get smsPacksBuyerLabel => 'الاسم الكامل';

  @override
  String get smsPacksEmailLabel => 'البريد الإلكتروني';

  @override
  String get smsPacksCountryLabel => 'الدولة';

  @override
  String get smsPacksCityLabel => 'المدينة';

  @override
  String get smsPacksDistrictLabel => 'المنطقة';

  @override
  String get smsPacksPhoneLabel => 'رقم الهاتف';

  @override
  String get smsPacksTaxNumberLabel => 'الرقم الضريبي';

  @override
  String get smsPacksTaxOfficeLabel => 'مكتب الضرائب';

  @override
  String get smsPacksIdentityLabel => 'رقم الهوية';

  @override
  String get smsPacksAddressLabel => 'العنوان';

  @override
  String get smsPacksNoteLabel => 'ملاحظة';

  @override
  String get smsPacksSubmitLabel => 'إرسال';

  @override
  String get smsPacksNoPacksForType => 'لا توجد باقات متاحة لهذا النوع.';

  @override
  String smsPacksPriceWithTax(Object price) {
    return 'شامل ضريبة القيمة المضافة: ₺⁨$price⁩';
  }

  @override
  String smsPacksSmsCount(Object count) {
    return 'عدد الرسائل النصية: $count';
  }

  @override
  String get smsPacksSelectPackForSummary => 'اختر باقة لعرض الملخص.';

  @override
  String get smsPacksRefreshing => 'جارٍ التحديث…';

  @override
  String get smsPacksSavedAddressesLabel => 'العناوين المحفوظة';

  @override
  String get smsPacksSelectAddress => 'اختيار';

  @override
  String get smsPacksPlanLabel => 'الخطة';

  @override
  String get smsPacksPriceLabel => 'السعر';

  @override
  String get smsPacksVatIncluded => 'شامل ضريبة القيمة المضافة';

  @override
  String get smsPacksSubmitting => 'جارٍ الإرسال…';

  @override
  String get smsPacksAndroidOnlyTitle => 'الشراء من تطبيق أندرويد';

  @override
  String get smsPacksAndroidOnlyMessage =>
      'خطوات شراء باقات الرسائل النصية متاحة في تطبيق أندرويد فقط. يمكنك عرض الباقات على هذا الجهاز.';

  @override
  String iosPacksPurchaseStreamError(Object error) {
    return 'تعذّرت متابعة عملية الشراء عبر Apple: $error';
  }

  @override
  String get iosPacksPackIdMissing =>
      'لم يتم العثور على ios_product_id لهذه الباقة.';

  @override
  String iosPacksPackDetailsLoadFailed(Object error) {
    return 'تعذّر تحميل تفاصيل الباقة: $error';
  }

  @override
  String iosPacksPackDetailsTitle(Object name) {
    return 'تفاصيل باقة $name';
  }

  @override
  String get iosPacksNoPackDetails => 'لم يتم العثور على تفاصيل لهذه الباقة.';

  @override
  String iosPacksInvalidLink(Object value) {
    return 'رابط غير صالح: $value';
  }

  @override
  String iosPacksLinkOpenFailed(Object value) {
    return 'تعذّر فتح الرابط: $value';
  }

  @override
  String get iosPacksStoreKitUnavailable =>
      'خدمة StoreKit غير متاحة. قد لا يكون الجهاز أو حساب App Store جاهزًا.';

  @override
  String iosPacksStoreProductNotFound(Object productId) {
    return 'لم يعثر App Store على المنتج «⁨$productId⁩».';
  }

  @override
  String iosPacksStoreProductMissing(Object productId) {
    return 'لم يُحمّل المنتج «⁨$productId⁩» من App Store.';
  }

  @override
  String get iosPacksPlanSparkHeadline => 'بداية بسيطة وواضحة';

  @override
  String get iosPacksPlanBoostHeadline => 'أنجز أكثر بمرونة أكبر';

  @override
  String get iosPacksPlanPowerHeadline => 'مصممة لجدول أكثر انشغالًا';

  @override
  String get iosPacksPlanPrimeHeadline => 'وصول كامل لتجربة مميزة';

  @override
  String get iosPacksPlanDefaultHeadline => 'اختر الخطة التي تناسب طريقة عملك';

  @override
  String get iosPacksSubscriptionGeneric => 'اشتراك';

  @override
  String iosPacksBenefitAppointmentAccess(Object duration) {
    return 'تبقى إدارة المواعيد متاحة طوال مدة خطتك: $duration.';
  }

  @override
  String get iosPacksBenefitSecureCheckout =>
      'تتولى Apple عملية الدفع الآمن مباشرةً.';

  @override
  String get iosPacksBenefitManageSubscription =>
      'أدر التجديد والإلغاء من حسابك في App Store.';

  @override
  String get iosPacksAppleSubscription => 'اشتراك Apple';

  @override
  String get iosPacksHeroDescription =>
      'اختر فترة الفوترة وراجع السعر وأكمل الشراء بأمان عبر App Store.';

  @override
  String iosPacksStoreProductUnavailable(Object diagnostic) {
    return 'منتج App Store هذا غير متاح. $diagnostic';
  }

  @override
  String get iosPacksPurchaseStartFailed =>
      'تعذّر بدء طلب الشراء من App Store.';

  @override
  String iosPacksPurchaseFailed(Object error) {
    return 'خطأ في الشراء من App Store: $error';
  }

  @override
  String get iosPacksRestoreStarted => 'جارٍ استعادة مشتريات Apple…';

  @override
  String iosPacksRestoreFailed(Object error) {
    return 'تعذّر بدء الاستعادة: $error';
  }

  @override
  String get iosPacksRestoreSuccess => 'تمت استعادة اشتراك Apple.';

  @override
  String get iosPacksPurchaseSuccess => 'تم شراء اشتراك Apple بنجاح.';

  @override
  String get iosPacksPurchaseUnknownError =>
      'تعذّرت عملية الشراء من App Store.';

  @override
  String get iosPacksPurchaseCancelled => 'تم إلغاء الشراء.';

  @override
  String get iosPacksUnavailableInStore => 'غير متاح في App Store';

  @override
  String get iosPacksDetailsButton => 'تفاصيل الباقة';

  @override
  String get iosPacksNoProductsForType =>
      'لم يتم العثور على منتجات لهذا النوع من الخطط.';

  @override
  String get iosPacksSelectedPlan => 'الخطة المحددة';

  @override
  String get iosPacksActivationInfo => 'تفعيل فوري بعد الشراء من Apple';

  @override
  String get iosPacksAgreementDetails => 'التفاصيل';

  @override
  String get iosPacksAppointmentPackageInfo =>
      'تتطلب إدارة المواعيد صلاحية الباقة. ولا يُخصم من رصيد الرسائل إلا عند تفعيل إرسال رسالة نصية أو تذكير.';

  @override
  String get iosPacksLegalConsent =>
      'بالمتابعة، فإنك توافق على شروط الاستخدام وسياسة الخصوصية.';

  @override
  String get iosPacksTermsOfUse => 'شروط الاستخدام';

  @override
  String get iosPacksPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get iosPacksStoreUnavailableNow =>
      'منتجات App Store غير متاحة حاليًا.';

  @override
  String get iosPacksRestoreInProgress => 'جارٍ الاستعادة…';

  @override
  String get iosPacksRestore => 'استعادة';

  @override
  String get ordersTitle => 'الطلبات';

  @override
  String get ordersSessionExpired => 'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String get ordersSessionMissing => 'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String ordersFetchFailedStatus(Object status) {
    return 'تعذّر تحميل الطلبات (HTTP $status).';
  }

  @override
  String ordersFetchFailed(Object error) {
    return 'تعذّر تحميل الطلبات: $error';
  }

  @override
  String get ordersRetry => 'إعادة المحاولة';

  @override
  String get ordersEmpty => 'لا توجد طلبات حتى الآن.';

  @override
  String get ordersFilterAll => 'الكل';

  @override
  String get ordersFilterPaid => 'مدفوع';

  @override
  String get ordersFilterPending => 'قيد الانتظار';

  @override
  String get ordersFilterFailed => 'فشل';

  @override
  String get ordersPrev => 'السابق';

  @override
  String get ordersNext => 'التالي';

  @override
  String ordersPageLabel(Object current, Object total) {
    return 'الصفحة $current من $total';
  }

  @override
  String get ordersPack => 'الباقة';

  @override
  String get ordersType => 'النوع';

  @override
  String get ordersStatus => 'الحالة';

  @override
  String get ordersAmount => 'المبلغ';

  @override
  String get ordersDate => 'التاريخ';

  @override
  String get ordersTxnId => 'معرّف العملية';

  @override
  String get ordersPrice => 'السعر';

  @override
  String get ordersTax => 'الضريبة';

  @override
  String get ordersTotal => 'الإجمالي';

  @override
  String get ordersDetailTitle => 'الطلب';

  @override
  String get ordersStatusPaid => 'مدفوع';

  @override
  String get ordersStatusPending => 'قيد الانتظار';

  @override
  String get ordersStatusFailed => 'فشل';

  @override
  String get ordersStatusCancelled => 'ملغى';

  @override
  String get workingPrefsTitle => 'ساعات العمل';

  @override
  String get workingPrefsSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String workingPrefsLoadFailedStatus(Object status) {
    return 'تعذّر تحميل ساعات العمل (HTTP $status).';
  }

  @override
  String workingPrefsLoadFailed(Object error) {
    return 'تعذّر تحميل ساعات العمل: $error';
  }

  @override
  String get workingPrefsSaveSuccess => 'تم الحفظ.';

  @override
  String workingPrefsSaveFailedStatus(Object status) {
    return 'تعذّر الحفظ (HTTP $status).';
  }

  @override
  String workingPrefsSaveFailed(Object error) {
    return 'تعذّر الحفظ: $error';
  }

  @override
  String get workingPrefsRetry => 'إعادة المحاولة';

  @override
  String get workingPrefsFirstSessionTitle => 'عدد فترات الموعد الأول';

  @override
  String get workingPrefsSessionLabel => 'الفترة';

  @override
  String get workingPrefsSelect => 'اختيار';

  @override
  String workingPrefsSessionOption(Object count) {
    return 'عدد الفترات: $count';
  }

  @override
  String get workingPrefsDaySubtitle => 'حالة التوفر والنطاقات الزمنية';

  @override
  String get workingPrefsStatusLabel => 'الحالة';

  @override
  String get workingPrefsTimeSlotsLabel => 'الفترات الزمنية';

  @override
  String get workingPrefsWorking => 'متاح';

  @override
  String get workingPrefsAddSlot => 'إضافة فترة زمنية';

  @override
  String get workingPrefsStart => 'البداية';

  @override
  String get workingPrefsEnd => 'النهاية';

  @override
  String get workingPrefsPeriod => 'مدة الفترة بالدقائق';

  @override
  String get workingPrefsDelete => 'حذف';

  @override
  String get workingPrefsSaving => 'جارٍ الحفظ…';

  @override
  String get workingPrefsSave => 'حفظ';

  @override
  String get workingPrefsHolidaysTitle => 'الإجازات';

  @override
  String get workingPrefsHolidaysEmpty => 'لم تُضف أي إجازات حتى الآن.';

  @override
  String get workingPrefsHolidayAdd => 'إضافة إجازة';

  @override
  String get workingPrefsHolidayStart => 'البداية';

  @override
  String get workingPrefsHolidayEnd => 'النهاية';

  @override
  String get workingPrefsHolidayReason => 'السبب (اختياري)';

  @override
  String get workingPrefsTemplatesTitle => 'قوالب جاهزة';

  @override
  String get workingPrefsTemplatesSubtitle => 'اختر قالبًا للبدء بسرعة';

  @override
  String get workingPrefsTemplatesApply => 'تطبيق';

  @override
  String workingPrefsTemplatesApplied(String name) {
    return 'تم تطبيق القالب «$name».';
  }

  @override
  String get workingPrefsTemplatesConfirmTitle => 'تطبيق القالب';

  @override
  String get workingPrefsTemplatesConfirmBody =>
      'هل تريد تطبيق هذا القالب؟ سيتم استبدال ساعات عملك الحالية.';

  @override
  String get workingPrefsTemplatesCancel => 'إلغاء';

  @override
  String get smsTemplatesTitle => 'قوالب الرسائل النصية';

  @override
  String get smsTemplatesSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String smsTemplatesFetchFailedStatus(Object status) {
    return 'تعذّر تحميل القوالب (HTTP $status).';
  }

  @override
  String smsTemplatesFetchFailed(Object error) {
    return 'تعذّر تحميل القوالب: $error';
  }

  @override
  String get smsTemplatesUpdated => 'تم تحديث قوالب الرسائل النصية.';

  @override
  String smsTemplatesSaveFailedStatus(Object status) {
    return 'تعذّر الحفظ (HTTP $status).';
  }

  @override
  String smsTemplatesSaveFailed(Object error) {
    return 'تعذّر الحفظ: $error';
  }

  @override
  String get smsTemplatesSelect => 'اختيار';

  @override
  String get smsTemplatesNotFound => 'لم يتم العثور على قالب';

  @override
  String get smsTemplatesCustomerTemplates => 'قوالب الرسائل النصية للعملاء';

  @override
  String smsTemplatesSelectionId(Object id) {
    return 'معرّف الاختيار: $id';
  }

  @override
  String get smsTemplatesMain => 'الرسالة الأساسية';

  @override
  String get smsTemplatesReminder => 'التذكير';

  @override
  String get smsTemplatesCancel => 'الإلغاء';

  @override
  String get smsTemplatesUpdate => 'التحديث';

  @override
  String get smsTemplatesSave => 'حفظ';

  @override
  String get smsTemplatesSaving => 'جارٍ الحفظ…';

  @override
  String get smsTemplatesRefresh => 'تحديث';

  @override
  String smsTemplatesFallbackTitle(Object id) {
    return 'القالب رقم $id';
  }

  @override
  String get smsTemplatesGuideTitle => 'اختيار القوالب';

  @override
  String get smsTemplatesGuideBody => 'اختر قالب رسالة نصية لكل فئة.';

  @override
  String get smsTemplatesGuideHint =>
      'اضغط على البطاقات لاختيار القوالب. يتم تمييز البطاقة المحددة وعرضها في المعاينة المباشرة أدناه.';

  @override
  String get smsTemplatesMainDescription =>
      'الرسالة المُرسلة عند إنشاء موعد جديد.';

  @override
  String get smsTemplatesReminderDescription =>
      'الرسالة المُرسلة للتذكير قبل الموعد.';

  @override
  String get smsTemplatesCancelDescription =>
      'الرسالة المُرسلة عند إلغاء موعد.';

  @override
  String get smsTemplatesUpdateDescription =>
      'الرسالة المُرسلة عند تعديل تاريخ الموعد أو وقته.';

  @override
  String get smsTemplatesPreviewTitle => 'معاينة مباشرة';

  @override
  String get smsTemplatesPreviewEmpty => 'لم يُحدّد قالب لهذه الفئة بعد.';

  @override
  String get smsTemplatesSelected => 'محدد';

  @override
  String get supportTitle => 'الدعم';

  @override
  String get supportSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String supportFetchFailedStatus(Object status) {
    return 'تعذّر تحميل طلبات الدعم (HTTP $status).';
  }

  @override
  String supportFetchFailed(Object error) {
    return 'تعذّر تحميل طلبات الدعم: $error';
  }

  @override
  String get supportCreateValidation => 'العنوان والرسالة مطلوبان.';

  @override
  String get supportCreateSuccess => 'تم إنشاء طلب الدعم.';

  @override
  String supportCreateFailedStatus(Object status) {
    return 'تعذّر إنشاء الطلب (HTTP $status).';
  }

  @override
  String supportCreateFailed(Object error) {
    return 'تعذّر إنشاء الطلب: $error';
  }

  @override
  String get supportRetry => 'إعادة المحاولة';

  @override
  String get supportEmpty => 'لا توجد لديك طلبات دعم حتى الآن.';

  @override
  String get supportRefresh => 'تحديث';

  @override
  String get supportNewTicket => 'طلب دعم جديد';

  @override
  String get supportTitleLabel => 'العنوان';

  @override
  String get supportMessageLabel => 'رسالتك';

  @override
  String get supportSending => 'جارٍ الإرسال…';

  @override
  String get supportSend => 'إرسال';

  @override
  String get supportTickets => 'طلبات الدعم';

  @override
  String get supportMessagesCount => 'الرسائل';

  @override
  String get supportTicketDetail => 'تفاصيل طلب الدعم';

  @override
  String get supportTicketNotFound => 'لم يتم العثور على الطلب.';

  @override
  String get supportMessages => 'الرسائل';

  @override
  String get supportStatusClosing => 'جارٍ الإغلاق';

  @override
  String get supportCloseTicket => 'إغلاق الطلب';

  @override
  String supportCreatedAt(Object date) {
    return 'تاريخ الإنشاء: $date';
  }

  @override
  String get supportSenderYou => 'أنت';

  @override
  String get supportSenderSupport => 'الدعم';

  @override
  String get supportNoMessages => 'لا توجد رسائل حتى الآن.';

  @override
  String get supportReplyPlaceholder => 'رسالتك';

  @override
  String get supportReplyClosed =>
      'هذا الطلب مغلق؛ لا يمكنك إرسال رسائل جديدة.';

  @override
  String get supportReplySending => 'جارٍ الإرسال…';

  @override
  String get supportReplySend => 'إرسال الرد';

  @override
  String get supportReplyEmpty => 'لا يمكن ترك الرسالة فارغة.';

  @override
  String get supportReplySuccess => 'تم إرسال الرد.';

  @override
  String supportReplyFailedStatus(Object status) {
    return 'تعذّر إرسال الرد (HTTP $status).';
  }

  @override
  String supportReplyFailed(Object error) {
    return 'تعذّر إرسال الرد: $error';
  }

  @override
  String get supportCloseSuccess => 'تم إغلاق الطلب.';

  @override
  String supportCloseFailedStatus(Object status) {
    return 'تعذّر إغلاق الطلب (HTTP $status).';
  }

  @override
  String supportCloseFailed(Object error) {
    return 'تعذّر إغلاق الطلب: $error';
  }

  @override
  String supportMessagesMeta(Object count, Object date) {
    return 'عدد الرسائل: $count • $date';
  }

  @override
  String get supportStatusOpen => 'مفتوح';

  @override
  String get supportStatusPending => 'قيد الانتظار';

  @override
  String get supportStatusClosed => 'مغلق';

  @override
  String get supportPriority => 'الأولوية';

  @override
  String get profileLanguage => 'لغة التطبيق';

  @override
  String get profileLanguageEnglish => 'الإنجليزية';

  @override
  String get profileLanguageSaved => 'تم تحديث اللغة.';

  @override
  String get profileDeleteSectionTitle => 'حذف الحساب';

  @override
  String get profileDeleteSectionSubtitle => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get profileDeleteConfirmTitle => 'حذف الحساب';

  @override
  String get profileDeleteConfirmBody =>
      'سيُحذف حسابك وصفحتك العامة وعملاؤك ومواعيدك والبيانات المرتبطة بها نهائيًا. قد يُحتفظ بالحد الأدنى من بيانات الدفع لمدة محدودة. لا يؤدي ذلك إلى إلغاء اشتراكك في App Store أو Google Play؛ يجب إلغاؤه بشكل منفصل من إعدادات المتجر. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get profileDeleteCancel => 'إلغاء';

  @override
  String get profileDeleteAction => 'حذف الحساب';

  @override
  String get profileDeleteProcessing => 'جارٍ المعالجة…';

  @override
  String get profileDeleteSuccess => 'تم حذف الحساب بنجاح.';

  @override
  String get profileDeleteFailed => 'تعذّر تنفيذ طلب حذف الحساب.';

  @override
  String profileDeleteError(Object error) {
    return 'حدث خطأ أثناء حذف الحساب: $error';
  }

  @override
  String get dashboardNoActivePackage =>
      'ليس لديك باقة نشطة. يُرجى شراء باقة لاستخدام الرسائل النصية.';

  @override
  String get dashboardBuyPackage => 'شراء باقة';

  @override
  String get aiProfileBannerBadge => 'مساعد Liik الذكي';

  @override
  String get aiProfileBannerTitle => 'إنشاء ملف بالذكاء الاصطناعي';

  @override
  String get aiProfileBannerDesc =>
      'يكتب الذكاء الاصطناعي ملفًا يساعد على تحويل المتابعين إلى حجوزات؛ ما عليك سوى مشاركة خبرتك.';

  @override
  String get aiProfileTitle => 'الملف الذكي';

  @override
  String get aiProfileAiBadge => 'مساعد Liik الذكي';

  @override
  String get aiProfileSubtitle => 'أنشئ ملفك المهني خلال ثوانٍ';

  @override
  String get aiProfileLoading => 'جارٍ تحميل الملف الذكي…';

  @override
  String get aiProfileRetry => 'إعادة المحاولة';

  @override
  String get aiProfileSave => 'حفظ';

  @override
  String get aiProfileSaving => 'جارٍ الحفظ…';

  @override
  String get aiProfileTabProfile => 'الملف الشخصي';

  @override
  String get aiProfileTabLinks => 'الروابط';

  @override
  String get aiProfileTabTheme => 'القالب';

  @override
  String get aiProfileRemainingNone => 'تم';

  @override
  String get aiProfileGenerateTitle => 'إنشاء بالذكاء الاصطناعي';

  @override
  String get aiProfileGenerateSubtitle =>
      'أدخل بياناتك ودع الذكاء الاصطناعي ينشئ ملفك';

  @override
  String get aiProfileGenerateButton => 'إنشاء بالذكاء الاصطناعي';

  @override
  String get aiProfileGenerating => 'جارٍ الإنشاء…';

  @override
  String get aiProfileGenerateLocked =>
      'نفدت محاولات الإنشاء بالذكاء الاصطناعي';

  @override
  String get aiProfileGenerateSuccess => 'ملفك جاهز!';

  @override
  String get aiProfileGenerateSuccessHint => 'يمكنك تعديل المحتوى أدناه';

  @override
  String get aiProfileMsgAnalyzing => 'جارٍ تحليل ملفك…';

  @override
  String get aiProfileMsgPreparing => 'جارٍ إعداد محتوى يناسب مهنتك…';

  @override
  String get aiProfileMsgSelecting => 'جارٍ اختيار أفضل العبارات…';

  @override
  String get aiProfileMsgSeo => 'جارٍ تحسين الظهور في محركات البحث…';

  @override
  String get aiProfileMsgFinalizing => 'جارٍ إضافة اللمسات الأخيرة…';

  @override
  String get aiProfileMsgWait => 'قد يستغرق ذلك بضع ثوانٍ';

  @override
  String get aiProfileFieldProfession => 'المهنة *';

  @override
  String get aiProfileFieldProfessionError => 'يُرجى اختيار المهنة';

  @override
  String get aiProfileFieldExpertise => 'مجال التخصص *';

  @override
  String get aiProfileFieldExpertiseHint => 'التغذية الرياضية، إدارة الوزن';

  @override
  String get aiProfileFieldExpertiseError => 'حقل مطلوب';

  @override
  String get aiProfileFieldAudience => 'الجمهور المستهدف *';

  @override
  String get aiProfileFieldAudienceHint => 'البالغون الراغبون في تحسين لياقتهم';

  @override
  String get aiProfileFieldAudienceError => 'حقل مطلوب';

  @override
  String get aiProfileFieldExperience => 'سنوات الخبرة';

  @override
  String get aiProfileFieldExperienceHint => '0–50';

  @override
  String get aiProfileFieldExperienceError => 'يجب أن تكون القيمة بين 0 و50';

  @override
  String get aiProfileFieldTone => 'أسلوب الكتابة';

  @override
  String get aiProfileFieldAchievement => 'إنجاز أو عضوية';

  @override
  String get aiProfileFieldAchievementHint => 'جمعية مهنية';

  @override
  String get aiProfileFieldNote => 'ملاحظة إضافية';

  @override
  String get aiProfileFieldNoteHint => 'اكتب باختصار ووضوح';

  @override
  String get aiProfileFieldBio => 'النبذة أو الوصف (20 حرفًا على الأقل)';

  @override
  String get aiProfileFieldFooter => 'نص أسفل الصفحة';

  @override
  String get aiProfileSectionSeo => 'إعدادات الظهور في محركات البحث';

  @override
  String get aiProfileFieldSeoTitle => 'عنوان محركات البحث (70 حرفًا كحد أقصى)';

  @override
  String get aiProfileFieldSeoDesc => 'الوصف التعريفي (170 حرفًا كحد أقصى)';

  @override
  String get aiProfileFieldSeoKeywords =>
      'الكلمات المفتاحية — افصل بينها بفواصل (300 حرف كحد أقصى)';

  @override
  String get aiProfileLinksSubtitle => 'أضف الروابط واختر إظهارها أو إخفاءها.';

  @override
  String get aiProfileLinksSave => 'حفظ الروابط';

  @override
  String get aiProfileLinksSaving => 'جارٍ الحفظ…';

  @override
  String get aiProfileThemeNoPreview => 'اختر قالبًا.';

  @override
  String get aiProfileThemeNoUser => 'تعذّر تحميل بيانات المستخدم.';

  @override
  String get aiProfileReminderTitle => 'المحتوى جاهز — لا تنسَ حفظه!';

  @override
  String get aiProfileReminderSubtitle => 'اضغط على زر الحفظ في أعلى الشاشة';

  @override
  String get aiProfileSaveSuccess => 'تم الحفظ!';

  @override
  String get aiProfileSaveBioMin => 'يجب ألا تقل النبذة عن 20 حرفًا.';

  @override
  String get aiProfileThemeApplied => 'تم تطبيق القالب.';

  @override
  String get aiProfileLinksSaved => 'تم حفظ الروابط.';

  @override
  String get aiProfileLimitReached =>
      'وصلت إلى الحد اليومي لاستخدام الذكاء الاصطناعي.';

  @override
  String get aiProfileValidationErrors => 'يُرجى تصحيح الأخطاء في النموذج.';

  @override
  String get aiProfileSessionMissing =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مجددًا.';

  @override
  String aiProfileRemainingCount(Object count) {
    return 'المتبقي: $count';
  }

  @override
  String aiProfileFetchError(Object status) {
    return 'تعذّر تحميل البيانات (HTTP $status).';
  }

  @override
  String aiProfileConnectionError(Object error) {
    return 'خطأ في الاتصال: $error';
  }

  @override
  String aiProfileGenerateHttpError(Object status) {
    return 'تعذّر الإنشاء (HTTP $status).';
  }

  @override
  String aiProfileSaveHttpError(Object status) {
    return 'تعذّر الحفظ (HTTP $status).';
  }

  @override
  String aiProfileThemeHttpError(Object status) {
    return 'تعذّر حفظ القالب (HTTP $status).';
  }

  @override
  String aiProfileLinksHttpError(Object status) {
    return 'تعذّر حفظ الروابط (HTTP $status).';
  }

  @override
  String get onboardBadge1 => 'مساحتك الخاصة';

  @override
  String get onboardBadge2 => 'تنظيم أسهل للمواعيد';

  @override
  String get onboardBadge3 => 'جاهز للمشاركة';

  @override
  String get onboardSkip => 'تخطي';

  @override
  String get onboardContinue => 'متابعة';

  @override
  String get onboardStart => 'ابدأ مع Liik';

  @override
  String get onboardLogin => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get onboardPreviewName => 'مرحبًا، أنا أحمد';

  @override
  String get onboardPreviewTagline => 'أبدع. أشارك. أتواصل.';

  @override
  String get onboardPreviewExplore => 'اكتشف عالمي';

  @override
  String get onboardPreviewBook => 'لنحدّد موعدًا';

  @override
  String get onboardPreviewCall => 'مكالمة تعارف';

  @override
  String get onboardPreviewDuration => '30 دقيقة · عبر الإنترنت';

  @override
  String get onboardPreviewReady => 'رابط صفحتك جاهز';

  @override
  String get onboardPreviewShareHint => 'أضفه إلى ملفك ليسهل العثور عليك.';

  @override
  String get onboardPreviewConnections => 'رابط واحد. علاقات جديدة.';

  @override
  String get loginSubtitle => 'سجّل الدخول إلى حسابك وتابع من حيث توقفت';

  @override
  String get loginOr => 'أو';

  @override
  String get loginNoAccount => 'ليس لديك حساب؟';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get registerUsername => 'اسم المستخدم (اختياري)';

  @override
  String get registerSubmit => 'إنشاء الحساب';

  @override
  String get registerError => 'حدث خطأ أثناء إنشاء الحساب.';

  @override
  String get authTokenMissing => 'تعذّر الحصول على رمز تسجيل الدخول.';

  @override
  String get authUnauthorized => 'لم تتم الموافقة على تسجيل الدخول.';

  @override
  String get authGoogleCancelled => 'تم إلغاء تسجيل الدخول باستخدام Google.';

  @override
  String get authGoogleTokenMissing =>
      'تعذّر الحصول على رمز تسجيل الدخول من Google.';

  @override
  String get verifyEmailPending =>
      'لم يتم تأكيد البريد الإلكتروني بعد. تحقّق من صندوق الوارد.';

  @override
  String get authConnectionError => 'تعذّر الاتصال بالخادم.';

  @override
  String get verifyEmailResent => 'تمت إعادة إرسال رسالة التأكيد.';

  @override
  String get commonSendFailed => 'تعذّر الإرسال.';

  @override
  String get verifyEmailTitle => 'تأكيد بريدك الإلكتروني';

  @override
  String get verifyEmailCheck => 'لقد أكّدت بريدي الإلكتروني';

  @override
  String get verifyEmailResend => 'إعادة الإرسال';

  @override
  String get verifyEmailOtherAccount => 'تسجيل الدخول بحساب آخر';

  @override
  String get dashboardImageFailed => 'تعذّر إنشاء الصورة.';

  @override
  String get commonNoResults => 'لم يتم العثور على نتائج';

  @override
  String get dashboardPackageActivated => 'تم تفعيل باقتك! 🎉';

  @override
  String get commonError => 'حدث خطأ ما.';

  @override
  String get dashboardWelcomeGiftTitle => 'احصل على هدية الترحيب';

  @override
  String get dashboardWelcomeGiftDescription =>
      'أكمل النموذج لتفعيل 100 رسالة نصية مجانية لمدة شهر.';

  @override
  String get commonChoose => 'اختر…';

  @override
  String get dashboardCityRequired => 'المدينة *';

  @override
  String get dashboardCityHint => 'مثلًا: الرياض';

  @override
  String get dashboardInstagramOptional => 'Instagram (اختياري)';

  @override
  String get dashboardActivatePackage => 'تفعيل الباقة';

  @override
  String get dashboardWelcomeGiftBadge => 'هدية الترحيب';

  @override
  String get dashboardWelcomeGiftOffer => '100 رسالة نصية مجانية لمدة شهر';

  @override
  String get dashboardWelcomeGiftHint =>
      'هديتك بانتظارك. أكمل النموذج لتفعيلها.';

  @override
  String get dashboardReviewTitle => 'هل تستمتع باستخدام Liik؟';

  @override
  String get dashboardReviewHint => 'يساعدنا تقييمك على التطور.';

  @override
  String get dashboardReviewAction => 'تقييم Liik';

  @override
  String get commonView => 'عرض';

  @override
  String get dashboardTopUp => 'إضافة رصيد';

  @override
  String get dashboardFeedbackTitle => 'كيف كانت تجربتك مع Liik؟';

  @override
  String get dashboardFeedbackHint => 'شارك تجربتك لمساعدتنا على التحسين.';

  @override
  String get dashboardFeedbackComment => 'تعليقك (اختياري)…';

  @override
  String get dashboardFeedbackSubmit => 'إرسال التقييم';

  @override
  String get commonNotNow => 'ليس الآن';

  @override
  String get ratingVeryBad => 'سيئ جدًا';

  @override
  String get ratingBad => 'سيئ';

  @override
  String get ratingGood => 'جيد';

  @override
  String get ratingExcellent => 'ممتاز!';

  @override
  String get ratingSelect => 'اختر تقييمًا';

  @override
  String get workingTemplateAfternoon => 'بعد الظهر';

  @override
  String get workingTemplateEvening => 'مساءً';

  @override
  String get announcementWarning => 'تنبيه';

  @override
  String get announcementUpdate => 'تحديث';

  @override
  String get announcementConnectionError => 'خطأ في الاتصال.';

  @override
  String get announcementReadAll => 'تحديد الكل كمقروء';

  @override
  String get announcementEmpty => 'لا توجد إعلانات حتى الآن';

  @override
  String get announcementDownload => 'تنزيل التحديث';

  @override
  String get blogTitle => 'المقالات';

  @override
  String get blogViewAll => 'عرض الكل';

  @override
  String get blogLoadFailed => 'تعذّر تحميل المقالات.';

  @override
  String get commonAll => 'الكل';

  @override
  String get blogEmptyCategory => 'لا توجد مقالات في هذه الفئة بعد';

  @override
  String get blogReadMore => 'قراءة المزيد';

  @override
  String get aiProfileBioPreview => 'معاينة الصفحة الشخصية';

  @override
  String get aiProfileConversionPage => 'صفحة حجوزاتي';

  @override
  String get aiProfileConversionHint => 'حوّل المتابعين إلى حجوزات';

  @override
  String get aiProfilePageTitle => 'عنوان الصفحة';

  @override
  String get aiProfileMetaPlaceholder =>
      'يظهر الوصف التعريفي هنا. صِف صفحتك لنتائج البحث.';

  @override
  String get aiProfileGooglePreview => 'معاينة نتائج بحث Google';

  @override
  String get aiProfileIncompleteResponse =>
      'استجابة الذكاء الاصطناعي غير مكتملة. تم الاحتفاظ بمحتواك الحالي. يُرجى المحاولة مجددًا.';

  @override
  String get aiProfileSeoScore => 'تقييم الظهور في محركات البحث:';

  @override
  String get aiProfileSeoWeak => 'ضعيف';

  @override
  String get aiProfileSeoExcellent => 'ممتاز';

  @override
  String get aiProfileThemeAutoSave => 'اضغط على قالب لحفظه تلقائيًا';

  @override
  String get aiProfileEditLinks => 'تعديل روابطي';

  @override
  String get aiProfilePreviewLoading => 'جارٍ تحميل المعاينة…';

  @override
  String get aiProfilePreviewFailed => 'تعذّر تحميل المعاينة';

  @override
  String get professionTrainer => 'مدرب شخصي';

  @override
  String get professionBeautician => 'متخصص في التجميل';

  @override
  String get professionCoach => 'مدرب واستشاري';

  @override
  String get aiProfileProfessionTemplate => 'بداية سريعة تناسب مهنتك';

  @override
  String get aiProfileReorderLinks =>
      'اسحب الروابط النشطة وأفلتها لإعادة ترتيبها';

  @override
  String get appointmentDateTimeHeading => 'التاريخ والوقت';

  @override
  String authRegisterFailed(int status) {
    return 'تعذّر إنشاء الحساب (HTTP $status).';
  }

  @override
  String authLoginFailed(int status) {
    return 'تعذّر تسجيل الدخول (HTTP $status).';
  }

  @override
  String authGoogleFailed(int status) {
    return 'تعذّر تسجيل الدخول باستخدام Google (HTTP $status).';
  }

  @override
  String authConnectionFailed(String error) {
    return 'تعذّر الاتصال بالخادم: $error';
  }

  @override
  String authGoogleError(String error) {
    return 'تعذّر تسجيل الدخول باستخدام Google: $error';
  }

  @override
  String authAppleError(String error) {
    return 'تعذّر تسجيل الدخول باستخدام Apple: $error';
  }

  @override
  String verifyEmailFailed(int status) {
    return 'تعذّر التحقق من التأكيد (HTTP $status).';
  }

  @override
  String verifyEmailDescription(String email) {
    return 'أرسلنا رابط تأكيد إلى ⁨$email⁩. افتح الرابط ثم اضغط على الزر أدناه.';
  }

  @override
  String verifyEmailResendCountdown(int seconds) {
    return 'إعادة الإرسال ($seconds ث)';
  }

  @override
  String get announcementInfo => 'معلومات';

  @override
  String get announcementPromo => 'عرض';

  @override
  String get announcementFeature => 'ميزة جديدة';

  @override
  String get announcementTitle => 'إعلان';

  @override
  String get announcementsTitle => 'الإعلانات';

  @override
  String get ratingAverage => 'متوسط';

  @override
  String get workingTemplateStandard => 'الجدول المعتاد';

  @override
  String get workingTemplateExpert => 'الاثنين إلى السبت';

  @override
  String get workingTemplateWeekend => 'السبت والأحد';

  @override
  String get professionDietitian => 'اختصاصي تغذية';

  @override
  String get professionPsychologist => 'اختصاصي نفسي';

  @override
  String get professionPhysiotherapist => 'اختصاصي علاج طبيعي';

  @override
  String get aiToneFriendly => 'ودّي';

  @override
  String get aiToneFriendlyHint => 'لغة دافئة وطبيعية';

  @override
  String get aiToneProfessional => 'مهني';

  @override
  String get aiToneProfessionalHint => 'أسلوب رسمي يبعث على الثقة';

  @override
  String get aiToneWarm => 'دافئ';

  @override
  String get aiToneWarmHint => 'متفهّم وقريب من الجمهور';

  @override
  String get linkLocation => 'الموقع الجغرافي';

  @override
  String get linkWebsite => 'الموقع الإلكتروني';

  @override
  String previewLoadError(String error) {
    return 'تعذّر تحميل المعاينة: $error';
  }

  @override
  String announcementLoadFailed(int status) {
    return 'تعذّر تحميل الإعلانات (HTTP $status).';
  }

  @override
  String announcementMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقيقة',
      many: 'قبل $count دقيقة',
      few: 'قبل $count دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة',
      zero: 'الآن',
    );
    return '$_temp0';
  }

  @override
  String announcementHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count ساعة',
      many: 'قبل $count ساعة',
      few: 'قبل $count ساعات',
      two: 'قبل ساعتين',
      one: 'قبل ساعة',
      zero: 'قبل أقل من ساعة',
    );
    return '$_temp0';
  }

  @override
  String announcementDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يوم',
      many: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String dashboardLowSms(int count) {
    return 'رصيد الرسائل النصية منخفض — المتبقي: $count.';
  }

  @override
  String get workingTemplateStandardDescription =>
      'الاثنين–الجمعة 09:00–12:00 / 13:00–17:00 · 20 دقيقة';

  @override
  String get workingTemplateAfternoonDescription =>
      'الاثنين–الجمعة 13:00–17:00 · 20 دقيقة';

  @override
  String get workingTemplateExpertDescription =>
      'الاثنين–السبت 09:00–12:00 / 13:00–17:00 · 20 دقيقة';

  @override
  String get workingTemplateEveningDescription =>
      'الاثنين–السبت 17:00–21:00 · 45 دقيقة';

  @override
  String get workingTemplateWeekendDescription =>
      'السبت–الأحد 10:00–17:00 · 30 دقيقة';

  @override
  String get loginWelcome => 'مرحبًا بعودتك.';

  @override
  String get loginWelcomeDescription =>
      'روابطك وحجوزاتك وعلاقاتك القادمة. كلها في مكان واحد.';

  @override
  String get loginEmailHint => 'you@example.com';

  @override
  String get loginPasswordHint => 'أدخل كلمة المرور';

  @override
  String get loginShowPassword => 'إظهار كلمة المرور';

  @override
  String get loginHidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginEmailValidation => 'أدخل بريدًا إلكترونيًا صحيحًا.';

  @override
  String get loginPasswordValidation => 'أدخل كلمة المرور.';

  @override
  String get loginApple => 'تسجيل الدخول باستخدام Apple';

  @override
  String get dashboardWelcome => 'يومك، أكثر ترابطًا.';

  @override
  String get dashboardBioHint =>
      'رابط واحد يجمع عالمك. شاركه حيث يتواصل معك الناس.';

  @override
  String get dashboardCopyLink => 'نسخ الرابط';

  @override
  String get dashboardBioEmptyTitle => 'علاقتك القادمة تبدأ هنا.';

  @override
  String get dashboardBioEmptyHint =>
      'أنشئ صفحتك على Liik لتجمع روابطك وحجوزاتك.';

  @override
  String get dashboardScheduleEmptyHint =>
      'لديك وقت متاح اليوم. أضف موعدًا أو شارك صفحة حجوزاتك.';

  @override
  String get dashboardViewAppointments => 'عرض المواعيد';

  @override
  String dashboardAnnouncements(int count) {
    return 'إعلانات جديدة: $count';
  }

  @override
  String get appointmentsHeading => 'يومك، أكثر تنظيمًا.';

  @override
  String get appointmentsInView => 'في هذا العرض';

  @override
  String get appointmentsPlanRequired => 'خطتك الحالية لا تشمل إدارة المواعيد.';

  @override
  String get calendarLoadError =>
      'تعذّر تحميل هذا الأسبوع. يُرجى المحاولة مجددًا.';

  @override
  String get contactsSubtitle =>
      'عملاؤك في مكان واحد. اجمع بياناتهم ومواعيدهم.';

  @override
  String get contactsAll => 'الكل';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عميل',
      many: '$count عميلًا',
      few: '$count عملاء',
      two: 'عميلان',
      one: 'عميل واحد',
      zero: 'لا يوجد عملاء',
    );
    return '$_temp0';
  }

  @override
  String get contactsNoResults =>
      'لا يوجد عملاء مطابقون. جرّب اسمًا أو رقم هاتف أو بريدًا إلكترونيًا آخر.';

  @override
  String get contactsLoadError => 'تعذّر تحميل العملاء. يُرجى المحاولة مجددًا.';

  @override
  String get contactsSaveError =>
      'تعذّر حفظ بيانات هذا العميل. يُرجى المحاولة مجددًا.';

  @override
  String get contactsPhoneInvalid =>
      'أدخل رقم هاتف صحيحًا لا يزيد عن 15 رقمًا.';

  @override
  String get contactsEmailInvalid => 'أدخل بريدًا إلكترونيًا صحيحًا.';

  @override
  String get linksSubtitle =>
      'روابطك بأسلوبك. اجمع كل ما تشاركه في صفحتك على Liik.';

  @override
  String get linksFormSubtitle =>
      'اختر نوع الرابط وأضف الوجهة وخصّصه كما تريد.';

  @override
  String get linksOrderHint => 'اسحب المقبض لتغيير ترتيب الروابط في صفحتك.';

  @override
  String get linksOrderError =>
      'تعذّر حفظ الترتيب. تمت استعادة الترتيب السابق.';

  @override
  String get linksLoadError => 'تعذّر تحميل روابطك.';

  @override
  String get linksRetryHint => 'تحقّق من اتصالك وحاول مجددًا.';

  @override
  String get linksSettingsError =>
      'تعذّر تحميل أنواع الروابط والألوان. يُرجى المحاولة مجددًا.';

  @override
  String get linksDeleteTitle => 'حذف هذا الرابط؟';

  @override
  String get linksDeleteBody => 'سيُزال هذا الرابط من صفحتك على Liik.';

  @override
  String get linksDestinationRequired => 'أدخل وجهة لهذا الرابط.';

  @override
  String get linksTextTooLong => 'استخدم 255 حرفًا أو أقل.';

  @override
  String get linksMoveUp => 'نقل لأعلى';

  @override
  String get linksMoveDown => 'نقل لأسفل';

  @override
  String get linksDrag => 'اسحب لإعادة الترتيب';

  @override
  String get linksActions => 'إجراءات الرابط';

  @override
  String get themesSubtitle =>
      'اجعل صفحتك على Liik تعبّر عنك. اختر قالبًا وعاين مظهره.';

  @override
  String get themesCurrent => 'القالب الحالي';

  @override
  String get themesUnsaved => 'معاينة قالب جديد · لم يُحفظ بعد';

  @override
  String get themesApplied => 'تم تطبيق القالب';

  @override
  String get themesRefreshPreview => 'تحديث المعاينة';

  @override
  String get themesLoadError => 'تعذّر تحميل القوالب. يُرجى المحاولة مجددًا.';

  @override
  String get themesSaveErrorMessage =>
      'تعذّر حفظ هذا القالب. يُرجى المحاولة مجددًا.';

  @override
  String get themesViewPreview => 'عرض المعاينة';

  @override
  String get profileTimezone => 'المنطقة الزمنية المحلية';

  @override
  String get profileTimezoneHint =>
      'تستخدم مواعيدك وساعات عملك هذه المنطقة الزمنية. تتم معالجة تغييرات التوقيت الصيفي تلقائيًا.';

  @override
  String get profileTimezoneSearch => 'البحث عن مدينة أو منطقة زمنية';

  @override
  String get profileTimezoneLoadError =>
      'تعذّر تحميل المناطق الزمنية. يُرجى المحاولة مجددًا.';

  @override
  String get supportSubtitle =>
      'هل تحتاج إلى مساعدة؟ تواصل معنا وتابع طلبات الدعم هنا.';

  @override
  String get supportFormHint => 'أخبرنا بما حدث وكيف يمكننا مساعدتك.';

  @override
  String get supportActive => 'نشطة';

  @override
  String get supportFinished => 'تم حلها أو إغلاقها';

  @override
  String get supportFilterEmpty => 'لا توجد طلبات في هذه الفئة.';

  @override
  String get supportLoadError =>
      'تعذّر تحميل طلبات الدعم. يُرجى المحاولة مجددًا.';

  @override
  String get supportSendError => 'تعذّر إرسال رسالتك. يُرجى المحاولة مجددًا.';

  @override
  String get supportCloseError =>
      'تعذّر إغلاق هذا الطلب. يُرجى المحاولة مجددًا.';

  @override
  String get supportMessageTooShort => 'اكتب 5 أحرف على الأقل.';

  @override
  String get supportReplyTooShort => 'اكتب حرفين على الأقل.';

  @override
  String get supportCloseConfirm =>
      'هل تريد إغلاق هذا الطلب؟ لن تتمكن من الرد عليه بعد ذلك.';

  @override
  String get supportInProgress => 'قيد المعالجة';

  @override
  String get supportResolved => 'تم الحل';

  @override
  String get supportPriorityLow => 'أولوية منخفضة';

  @override
  String get supportPriorityMedium => 'أولوية عادية';

  @override
  String get supportPriorityHigh => 'أولوية عالية';

  @override
  String get supportPriorityUrgent => 'عاجل';

  @override
  String get analyticsTitle => 'التحليلات';

  @override
  String get analyticsIntro =>
      'تعرّف على كيفية وصول الناس إلى ملفك وتفاعلهم مع روابطك.';

  @override
  String get analyticsPeriod => 'فترة التقرير';

  @override
  String analyticsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 يوم',
    );
    return '$_temp0';
  }

  @override
  String get analyticsOverview => 'نظرة عامة';

  @override
  String get analyticsLinks => 'أداء الروابط';

  @override
  String get analyticsAudience => 'الجمهور';

  @override
  String get analyticsConversions => 'النقر إلى الوجهة';

  @override
  String get analyticsClicks => 'نقرات الروابط';

  @override
  String get analyticsVisitors => 'الزوار الفريدون';

  @override
  String get analyticsUniqueClicks => 'الأشخاص الذين نقروا';

  @override
  String get analyticsRate => 'معدل النقر';

  @override
  String get analyticsRedirects => 'مشاهدات صفحة إعادة التوجيه';

  @override
  String get analyticsPrevious => 'مقارنة بالفترة السابقة';

  @override
  String get analyticsNoPrevious => 'لا توجد فترة سابقة للمقارنة';

  @override
  String get analyticsUnchanged => 'دون تغيير';

  @override
  String get analyticsTrend => 'نقرات الروابط اليومية';

  @override
  String get analyticsTrendHint =>
      'إجمالي النقرات والأشخاص الذين نقروا لكل يوم.';

  @override
  String get analyticsEmpty => 'لا يوجد نشاط في هذه الفترة';

  @override
  String get analyticsEmptyText =>
      'ستظهر الزيارات ونقرات الروابط هنا عند استخدام الناس لصفحتك.';

  @override
  String get analyticsTopLinks => 'أهم الروابط';

  @override
  String get analyticsLink => 'الرابط';

  @override
  String get analyticsShare => 'نسبة النقرات';

  @override
  String get analyticsNoLinks => 'لم تُسجّل نقرات على الروابط بعد.';

  @override
  String get analyticsViews => 'الزوار';

  @override
  String get analyticsFunnel => 'من الملف الشخصي إلى الروابط';

  @override
  String get analyticsFunnelHint =>
      'يُحسب الزوار الفريدون والأشخاص الذين نقروا بشكل منفصل للفترة المحددة.';

  @override
  String get analyticsManual => 'يدوي';

  @override
  String get analyticsAutomatic => 'تلقائي';

  @override
  String get analyticsNavigation => 'طرق التنقل';

  @override
  String get analyticsNavigationHint =>
      'كيف ينتقل الزوار من صفحات إعادة التوجيه إلى الوجهات.';

  @override
  String get analyticsSources => 'مصادر الزيارات';

  @override
  String get analyticsDevices => 'الأجهزة';

  @override
  String get analyticsPlatforms => 'المنصات';

  @override
  String get analyticsBrowsers => 'المتصفحات';

  @override
  String get analyticsCountries => 'الدول';

  @override
  String get analyticsHours => 'النقرات حسب الساعة';

  @override
  String get analyticsWeekdays => 'النقرات حسب يوم الأسبوع';

  @override
  String get analyticsUnknown => 'غير معروف';

  @override
  String get analyticsMobile => 'هاتف محمول';

  @override
  String get analyticsDesktop => 'حاسوب';

  @override
  String get analyticsTablet => 'جهاز لوحي';

  @override
  String analyticsTimezone(String timezone) {
    return 'المنطقة الزمنية للتقرير: ⁨$timezone⁩';
  }

  @override
  String get analyticsDataNote =>
      'يُضمّن النشاط المسجّل فقط. تستخدم المقاييس الفريدة معرّفات زوار مجهولة الهوية.';

  @override
  String get analyticsRateNote =>
      'عدد الأشخاص الذين نقروا مقسومًا على عدد زوار الملف الفريدين. يقيس ذلك التفاعل مع الروابط.';

  @override
  String get analyticsLoadError =>
      'تعذّر تحميل التحليلات. يُرجى المحاولة مجددًا.';

  @override
  String get themesFree => 'مجاني';

  @override
  String get themesPremium => 'بريميوم';

  @override
  String get themesClassic => 'كلاسيكي';

  @override
  String get appointmentShare => 'مشاركة الموعد';

  @override
  String get appointmentCopyLink => 'نسخ الرابط';

  @override
  String get appointmentLinkCopied => 'تم نسخ الرابط';

  @override
  String get appointmentCode => 'رمز الموعد';

  @override
  String get appointmentDetails => 'تفاصيل الموعد';

  @override
  String get appointmentNotes => 'ملاحظات';

  @override
  String get appointmentStatusLabel => 'الحالة';

  @override
  String get appointmentOpenCalendar => 'عرض الموعد أو إضافته إلى التقويم';

  @override
  String get appointmentHistory => 'سجل المواعيد';

  @override
  String get appointmentShareFailed => 'تعذّرت مشاركة الموعد. جرّب نسخ الرابط.';

  @override
  String get appointmentTimezone => 'المنطقة الزمنية';

  @override
  String get calendarSubtitle =>
      'نظّم أسبوعك واعرض تفاصيل المواعيد وشارك الحجوزات.';

  @override
  String get profileDesignIntro =>
      'اجعل ملفك يعبّر عنك. أدر بياناتك وظهورها وإعدادات حسابك.';

  @override
  String get premiumTitle => 'Liik بريميوم';

  @override
  String get premiumIntro =>
      'مساحة أوسع لنمو أعمالك. تشمل الخطتان الشهرية والسنوية المزايا نفسها.';

  @override
  String get premiumStatusUnknown =>
      'حالة الاشتراك غير متاحة. حدّث للمحاولة مجددًا.';

  @override
  String get premiumCurrentPremium => 'خطتك: بريميوم';

  @override
  String get premiumCurrentFree => 'خطتك: مجاني';

  @override
  String premiumAccessUntil(String date) {
    return 'الوصول متاح حتى $date';
  }

  @override
  String get premiumRenewalOff =>
      'التجديد متوقف. يستمر الوصول حتى نهاية الفترة المدفوعة.';

  @override
  String get premiumReviewStore => 'راجع حالة اشتراكك والدفع في المتجر.';

  @override
  String get premiumAppointments => 'المواعيد';

  @override
  String get premiumCustomers => 'العملاء';

  @override
  String get premiumAnalytics => 'التحليلات';

  @override
  String get premiumThemes => 'القوالب';

  @override
  String get premiumDailyFive => '5 يوميًا';

  @override
  String get premiumUnlimited => 'غير محدود';

  @override
  String get premiumDays => 'أيام';

  @override
  String get premiumFreeThemes => 'القوالب المجانية';

  @override
  String get premiumAllThemes => 'جميع القوالب';

  @override
  String get premiumMonthly => 'شهري';

  @override
  String get premiumAnnual => 'سنوي';

  @override
  String get premiumUnavailable => 'غير متاح';

  @override
  String get premiumStoreNotReady => 'هذه الخطة غير متاحة للشراء حاليًا.';

  @override
  String get premiumSubscribe => 'الاشتراك في بريميوم';

  @override
  String get premiumRenewalTerms =>
      'تُخصم الدفعة من حسابك في المتجر. يُجدّد الاشتراك تلقائيًا بالسعر المعروض للفترة الشهرية أو السنوية المحددة ما لم يُلغَ. أدر التجديد أو ألغِه من حسابك في المتجر قبل موعد الفوترة التالي.';

  @override
  String get premiumRestore => 'استعادة المشتريات';

  @override
  String get premiumManage => 'إدارة الاشتراك';

  @override
  String get premiumPrivacy => 'سياسة الخصوصية';

  @override
  String get premiumTerms => 'شروط الاستخدام';

  @override
  String get premiumError => 'تعذّر الاتصال. يُرجى المحاولة مجددًا.';

  @override
  String get premiumPending => 'بانتظار إكمال الدفع من المتجر.';

  @override
  String get premiumVerifying => 'جارٍ التحقق من عملية الشراء…';

  @override
  String get premiumRestoring => 'جارٍ التحقق من المشتريات السابقة…';

  @override
  String get premiumCancelled => 'تم إلغاء الشراء. لم تتغير خطتك.';

  @override
  String get premiumVerified =>
      'تم التحقق من عملية الشراء. بريميوم جاهز للاستخدام.';

  @override
  String get premiumInactive =>
      'لا تمنح عملية الشراء هذه وصولًا إلى بريميوم حاليًا.';

  @override
  String get premiumVerificationFailed =>
      'لم نتمكن من التحقق من عملية الشراء بعد. عُد إلى التطبيق أو استخدم استعادة المشتريات للمحاولة مجددًا.';

  @override
  String get premiumAccountMismatch =>
      'عملية الشراء مرتبطة بحساب Liik آخر. سجّل الدخول إلى الحساب الذي استخدمته للشراء.';

  @override
  String get premiumRestoreFinished =>
      'اكتمل التحقق من المتجر. يتم التحقق من أي مشتريات مستعادة قبل تغيير خطتك.';

  @override
  String get premiumUpgrade => 'عرض بريميوم';

  @override
  String get premiumLimitReached =>
      'وصلت إلى حد الخطة المجانية. تبقى سجلاتك الحالية متاحة. قم بالترقية لإضافة المزيد.';

  @override
  String get premiumLocked => 'هذه الميزة متاحة ضمن بريميوم.';

  @override
  String premiumQuota(String used, String limit, String feature) {
    return '$feature: $used من $limit';
  }

  @override
  String premiumQuotaDate(String date, String timezone) {
    return 'المواعيد بتاريخ $date (⁨$timezone⁩)';
  }

  @override
  String get forgotPasswordTitle => 'نسيت كلمة المرور؟';

  @override
  String get forgotPasswordIntro =>
      'أدخل بريد حسابك الإلكتروني. سنرسل إليك رابطًا لاختيار كلمة مرور جديدة.';

  @override
  String get forgotPasswordSend => 'إرسال رابط إعادة التعيين';

  @override
  String get forgotPasswordSending => 'جارٍ الإرسال…';

  @override
  String get forgotPasswordSent =>
      'إذا كان هناك حساب مرتبط بهذا البريد، فسيصلك رابط إعادة التعيين قريبًا. تحقّق أيضًا من مجلد الرسائل غير المرغوب فيها. افتح الرابط واختر كلمة مرور جديدة، ثم عُد إلى Liik لتسجيل الدخول.';

  @override
  String get forgotPasswordBack => 'العودة إلى تسجيل الدخول';

  @override
  String get forgotPasswordThrottled =>
      'يُرجى الانتظار دقيقة قبل المحاولة مجددًا.';

  @override
  String get forgotPasswordError =>
      'تعذّر إرسال طلبك. تحقّق من اتصالك وحاول مجددًا.';

  @override
  String get contactsInternationalPhoneHint =>
      'لعميل جديد، أدرج علامة + ورمز الاتصال الدولي، مثل +966 50 123 4567.';

  @override
  String get customerCsvTitle => 'استيراد وتصدير CSV';

  @override
  String get customerCsvIntro =>
      'صدّر جميع العملاء المطابقين للبحث الحالي ومرشح الحرف، أو استورد قائمة عملاء.';

  @override
  String get customerCsvExport => 'تصدير CSV';

  @override
  String get customerCsvTemplate => 'نموذج CSV';

  @override
  String get customerCsvImport => 'استيراد CSV';

  @override
  String get customerCsvFileLimit =>
      'ملف CSV أو TXT بترميز UTF-8، بحجم أقصى 2 ميغابايت و5,000 عميل. يجب أن يحتوي الصف الأول على عناوين الأعمدة.';

  @override
  String get customerCsvChoose => 'اختيار ملف';

  @override
  String get customerCsvChange => 'تغيير الملف';

  @override
  String get customerCsvPreview => 'المعاينة ومطابقة الأعمدة';

  @override
  String get customerCsvProcessing => 'جارٍ معالجة ملف CSV…';

  @override
  String get customerCsvMapping => 'مطابقة الأعمدة';

  @override
  String get customerCsvMappingHelp =>
      'اربط كل حقل من حقول العميل بعمود في ملف CSV. الحقول المميزة بالرمز * مطلوبة. يجب أن تكون قيم الدولة رموزًا من حرفين مثل US.';

  @override
  String get customerCsvUnmapped => 'غير مرتبط';

  @override
  String get customerCsvRequired => 'اختر عمودًا لهذا الحقل المطلوب.';

  @override
  String get customerCsvDuplicate => 'استخدم كل عمود مرة واحدة فقط.';

  @override
  String get customerCsvSamples => 'أمثلة على القيم';

  @override
  String get customerCsvSafeHint =>
      'لن تتغير بيانات العملاء الحاليين، بما فيها المؤرشفة. تُتجاوز الأسماء المكررة. وجود خطأ في صف يلغي عملية الاستيراد بالكامل.';

  @override
  String get customerCsvFailed =>
      'تعذّرت عملية CSV. تحقّق من اتصالك وحاول مجددًا.';

  @override
  String get customerCsvCountry => 'الدولة';

  @override
  String customerCsvImported(String created, String skipped) {
    return 'تم استيراد $created من العملاء وتجاوز $skipped من السجلات المكررة.';
  }

  @override
  String get premiumFirstYear => 'عرض السنة الأولى';

  @override
  String premiumAnnualRenewal(String price) {
    return 'بعد ذلك ⁨$price⁩ سنويًا. يُجدّد الاشتراك تلقائيًا ما لم يُلغَ.';
  }

  @override
  String get premiumFreeLabel => 'مجاني';

  @override
  String get premiumPaidLabel => 'بريميوم';

  @override
  String get profilePublicHint => 'تظهر هذه المعلومات في صفحة الحجز العامة.';

  @override
  String get profilePreferencesTitle => 'التفضيلات';

  @override
  String get profilePreferencesHint =>
      'اختر المنطقة الزمنية للحجوزات ولغة التطبيق.';

  @override
  String get profileUnsaved => 'تغييرات غير محفوظة';

  @override
  String get profileUpToDate => 'تم حفظ جميع التغييرات';

  @override
  String get profileDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get profileDiscardBody =>
      'سيؤدي التحديث إلى استبدال تغييرات ملفك الشخصي غير المحفوظة.';

  @override
  String get profileDiscardAction => 'تجاهل وتحديث';

  @override
  String get profileUsernameHint => 'يُحدّث رابط صفحتك العامة بعد الحفظ.';

  @override
  String get profileLoadError =>
      'تعذّر تحميل ملفك الشخصي. تحقق من اتصالك وحاول مجددًا.';
}
