// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_id.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('en', 'GB'),
    Locale('en', 'US'),
    Locale('id'),
    Locale('id', 'ID'),
    Locale('pt'),
    Locale('pt', 'BR')
  ];

  /// No description provided for @dashboardReviewAiChanges.
  ///
  /// In en, this message translates to:
  /// **'Review AI changes (browser)'**
  String get dashboardReviewAiChanges;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginTitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @facebookLogin.
  ///
  /// In en, this message translates to:
  /// **'Continue with Facebook'**
  String get facebookLogin;

  /// No description provided for @googleLogin.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get googleLogin;

  /// No description provided for @onboardTitle1.
  ///
  /// In en, this message translates to:
  /// **'Your world.\nOne simple link.'**
  String get onboardTitle1;

  /// No description provided for @onboardDesc1.
  ///
  /// In en, this message translates to:
  /// **'Bring your links, services and everything that makes you, you, together on your Liik page.'**
  String get onboardDesc1;

  /// No description provided for @onboardTitle2.
  ///
  /// In en, this message translates to:
  /// **'Your next booking.\nJust a tap away.'**
  String get onboardTitle2;

  /// No description provided for @onboardDesc2.
  ///
  /// In en, this message translates to:
  /// **'Share your availability. Let visitors choose a time that works, while you focus on your day.'**
  String get onboardDesc2;

  /// No description provided for @onboardTitle3.
  ///
  /// In en, this message translates to:
  /// **'Show up.\nMake connections.'**
  String get onboardTitle3;

  /// No description provided for @onboardDesc3.
  ///
  /// In en, this message translates to:
  /// **'Create a page that feels like you, share your bio link and connect with new people.'**
  String get onboardDesc3;

  /// No description provided for @menuTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTitle;

  /// No description provided for @myLinks.
  ///
  /// In en, this message translates to:
  /// **'My Links'**
  String get myLinks;

  /// No description provided for @customersTitle.
  ///
  /// In en, this message translates to:
  /// **'My Contacts'**
  String get customersTitle;

  /// No description provided for @customersSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get customersSessionMissing;

  /// No description provided for @customersLoadFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Customers could not be loaded (HTTP {status}).'**
  String customersLoadFailedStatus(Object status);

  /// No description provided for @customersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Customers could not be loaded: {error}'**
  String customersLoadFailed(Object error);

  /// No description provided for @customersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search contact (name, phone, email)'**
  String get customersSearchHint;

  /// No description provided for @customersRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get customersRetry;

  /// No description provided for @customersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet.'**
  String get customersEmpty;

  /// No description provided for @customersLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get customersLoadMore;

  /// No description provided for @customersRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get customersRefresh;

  /// No description provided for @customersAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get customersAdd;

  /// No description provided for @customersEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Contact'**
  String get customersEdit;

  /// No description provided for @customersAddSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a new contact'**
  String get customersAddSubtitle;

  /// No description provided for @customersEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Edit contact details'**
  String get customersEditSubtitle;

  /// No description provided for @customersDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get customersDelete;

  /// No description provided for @customersDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete contact?'**
  String get customersDeleteConfirmTitle;

  /// No description provided for @customersDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this contact?'**
  String get customersDeleteConfirmBody;

  /// No description provided for @customersCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get customersCancel;

  /// No description provided for @customersSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get customersSave;

  /// No description provided for @customersSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get customersSaving;

  /// No description provided for @customersName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get customersName;

  /// No description provided for @customersPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get customersPhone;

  /// No description provided for @customersEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get customersEmail;

  /// No description provided for @customersAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get customersAddress;

  /// No description provided for @customersNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get customersNotes;

  /// No description provided for @contactsPhoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get contactsPhoneOptional;

  /// No description provided for @contactsEmailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get contactsEmailOptional;

  /// No description provided for @contactsReuseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Existing contact selected.'**
  String get contactsReuseSuccess;

  /// No description provided for @customersValidation.
  ///
  /// In en, this message translates to:
  /// **'Full Name is required.'**
  String get customersValidation;

  /// No description provided for @customersCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Contact created.'**
  String get customersCreateSuccess;

  /// No description provided for @customersUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Contact updated.'**
  String get customersUpdateSuccess;

  /// No description provided for @customersSaveFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Could not be saved (HTTP {status}).'**
  String customersSaveFailedStatus(Object status);

  /// No description provided for @customersSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not be saved: {error}'**
  String customersSaveFailed(Object error);

  /// No description provided for @customersDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Contact deleted.'**
  String get customersDeleteSuccess;

  /// No description provided for @customersDeleteFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Contact could not be deleted (HTTP {status}).'**
  String customersDeleteFailedStatus(Object status);

  /// No description provided for @customersDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Contact could not be deleted: {error}'**
  String customersDeleteFailed(Object error);

  /// No description provided for @customersAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get customersAppointments;

  /// No description provided for @customersNoAppointments.
  ///
  /// In en, this message translates to:
  /// **'No appointments for this contact.'**
  String get customersNoAppointments;

  /// No description provided for @customersAppointmentsLoadFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Appointments could not be loaded (HTTP {status}).'**
  String customersAppointmentsLoadFailedStatus(Object status);

  /// No description provided for @customersAppointmentsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointments could not be loaded: {error}'**
  String customersAppointmentsLoadFailed(Object error);

  /// No description provided for @customersCreateAppointment.
  ///
  /// In en, this message translates to:
  /// **'Add Appointment'**
  String get customersCreateAppointment;

  /// No description provided for @customersAppointmentDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get customersAppointmentDate;

  /// No description provided for @customersAppointmentTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get customersAppointmentTime;

  /// No description provided for @customersAppointmentNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get customersAppointmentNote;

  /// No description provided for @customersAppointmentNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add an appointment note...'**
  String get customersAppointmentNoteHint;

  /// No description provided for @customersEmptyForLetter.
  ///
  /// In en, this message translates to:
  /// **'No contacts starting with \"{letter}\" were found.'**
  String customersEmptyForLetter(Object letter);

  /// No description provided for @customersFirstAppointment.
  ///
  /// In en, this message translates to:
  /// **'First appointment?'**
  String get customersFirstAppointment;

  /// No description provided for @customersNoSms.
  ///
  /// In en, this message translates to:
  /// **'Do not send SMS'**
  String get customersNoSms;

  /// No description provided for @customersNoReminder.
  ///
  /// In en, this message translates to:
  /// **'Do not send reminder'**
  String get customersNoReminder;

  /// No description provided for @customersCreateAppointmentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Appointment created.'**
  String get customersCreateAppointmentSuccess;

  /// No description provided for @customersCreateAppointmentFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be created.'**
  String get customersCreateAppointmentFailed;

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get exit;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get dashboardTitle;

  /// No description provided for @dashboardHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your links and appointments in one place.'**
  String get dashboardHeroSubtitle;

  /// No description provided for @dashboardQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get dashboardQuickActions;

  /// No description provided for @dashboardMenuMain.
  ///
  /// In en, this message translates to:
  /// **'MAIN MENU'**
  String get dashboardMenuMain;

  /// No description provided for @dashboardMenuManagement.
  ///
  /// In en, this message translates to:
  /// **'MANAGEMENT'**
  String get dashboardMenuManagement;

  /// No description provided for @dashboardDrawerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your appointments and contacts here'**
  String get dashboardDrawerSubtitle;

  /// No description provided for @dashboardTopClicks.
  ///
  /// In en, this message translates to:
  /// **'Total Clicks'**
  String get dashboardTopClicks;

  /// No description provided for @dashboardRemainingSms.
  ///
  /// In en, this message translates to:
  /// **'Remaining SMS'**
  String get dashboardRemainingSms;

  /// No description provided for @dashboardBioPage.
  ///
  /// In en, this message translates to:
  /// **'Your Bio Page'**
  String get dashboardBioPage;

  /// No description provided for @dashboardLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied.'**
  String get dashboardLinkCopied;

  /// No description provided for @dashboardShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get dashboardShare;

  /// No description provided for @dashboardDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get dashboardDownload;

  /// No description provided for @dashboardQr.
  ///
  /// In en, this message translates to:
  /// **'QR'**
  String get dashboardQr;

  /// No description provided for @dashboardPackageInfo.
  ///
  /// In en, this message translates to:
  /// **'Package Info'**
  String get dashboardPackageInfo;

  /// No description provided for @dashboardPackageName.
  ///
  /// In en, this message translates to:
  /// **'Package name'**
  String get dashboardPackageName;

  /// No description provided for @dashboardStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get dashboardStart;

  /// No description provided for @dashboardEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get dashboardEnd;

  /// No description provided for @dashboardDailyClicks.
  ///
  /// In en, this message translates to:
  /// **'Daily Clicks'**
  String get dashboardDailyClicks;

  /// No description provided for @dashboardTopLinks.
  ///
  /// In en, this message translates to:
  /// **'Top Clicked Links'**
  String get dashboardTopLinks;

  /// No description provided for @dashboardNoClicks.
  ///
  /// In en, this message translates to:
  /// **'No click data yet.'**
  String get dashboardNoClicks;

  /// No description provided for @dashboardNoLinkClicks.
  ///
  /// In en, this message translates to:
  /// **'No link clicks yet.'**
  String get dashboardNoLinkClicks;

  /// No description provided for @dashboardTodayAppointments.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Appointments'**
  String get dashboardTodayAppointments;

  /// No description provided for @dashboardTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} today'**
  String dashboardTodayCount(Object count);

  /// No description provided for @dashboardNoAppointmentsData.
  ///
  /// In en, this message translates to:
  /// **'No appointment data for today.'**
  String get dashboardNoAppointmentsData;

  /// No description provided for @dashboardNoAppointments.
  ///
  /// In en, this message translates to:
  /// **'No appointments for today.'**
  String get dashboardNoAppointments;

  /// No description provided for @dashboardCustomerFallback.
  ///
  /// In en, this message translates to:
  /// **'Customer #{id}'**
  String dashboardCustomerFallback(Object id);

  /// No description provided for @dashboardCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get dashboardCalendar;

  /// No description provided for @dashboardAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get dashboardAppointments;

  /// No description provided for @dashboardHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get dashboardHome;

  /// No description provided for @dashboardWeeklyCalendar.
  ///
  /// In en, this message translates to:
  /// **'Weekly Calendar'**
  String get dashboardWeeklyCalendar;

  /// No description provided for @dashboardSmsPacks.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get dashboardSmsPacks;

  /// No description provided for @dashboardOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get dashboardOrders;

  /// No description provided for @dashboardWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'Working Hours'**
  String get dashboardWorkingHours;

  /// No description provided for @dashboardSmsTemplates.
  ///
  /// In en, this message translates to:
  /// **'SMS Templates'**
  String get dashboardSmsTemplates;

  /// No description provided for @dashboardRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get dashboardRetry;

  /// No description provided for @dashboardNoInternet.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection.'**
  String get dashboardNoInternet;

  /// No description provided for @dashboardSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get dashboardSessionMissing;

  /// No description provided for @dashboardLoadFailedWithStatus.
  ///
  /// In en, this message translates to:
  /// **'Dashboard could not be loaded (HTTP {status}).'**
  String dashboardLoadFailedWithStatus(Object status);

  /// No description provided for @dashboardLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Dashboard could not be loaded: {error}'**
  String dashboardLoadFailed(Object error);

  /// No description provided for @dashboardQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Bio Link QR'**
  String get dashboardQrTitle;

  /// No description provided for @dashboardShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Share failed: {error}'**
  String dashboardShareFailed(Object error);

  /// No description provided for @dashboardQrDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'QR could not be downloaded: {error}'**
  String dashboardQrDownloadFailed(Object error);

  /// No description provided for @dashboardLinkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Link could not be opened.'**
  String get dashboardLinkOpenFailed;

  /// No description provided for @dashboardWhatsAppFailed.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp could not be opened.'**
  String get dashboardWhatsAppFailed;

  /// No description provided for @dashboardWhatsAppFailedWithError.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp could not be opened: {error}'**
  String dashboardWhatsAppFailedWithError(Object error);

  /// No description provided for @dashboardShareBio.
  ///
  /// In en, this message translates to:
  /// **'Liik bio link'**
  String get dashboardShareBio;

  /// No description provided for @dashboardWhatsappSupport.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp Support'**
  String get dashboardWhatsappSupport;

  /// No description provided for @appointmentManagement.
  ///
  /// In en, this message translates to:
  /// **'Appointment Management'**
  String get appointmentManagement;

  /// No description provided for @appointmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your daily appointments and create new ones quickly.'**
  String get appointmentSubtitle;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @quickAppointment.
  ///
  /// In en, this message translates to:
  /// **'Add Appointment'**
  String get quickAppointment;

  /// No description provided for @showFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get showFilter;

  /// No description provided for @hideFilter.
  ///
  /// In en, this message translates to:
  /// **'Hide filter'**
  String get hideFilter;

  /// No description provided for @refreshList.
  ///
  /// In en, this message translates to:
  /// **'Refresh List'**
  String get refreshList;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Rescheduled'**
  String get statusRescheduled;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusNoShow.
  ///
  /// In en, this message translates to:
  /// **'No-show'**
  String get statusNoShow;

  /// No description provided for @customerPreview.
  ///
  /// In en, this message translates to:
  /// **'Customer Preview'**
  String get customerPreview;

  /// No description provided for @recentAppointments.
  ///
  /// In en, this message translates to:
  /// **'Recent Appointments'**
  String get recentAppointments;

  /// No description provided for @reschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get reschedule;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @timeSelect.
  ///
  /// In en, this message translates to:
  /// **'Time (choose)'**
  String get timeSelect;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @disableSms.
  ///
  /// In en, this message translates to:
  /// **'Disable SMS'**
  String get disableSms;

  /// No description provided for @smsOffForAppointment.
  ///
  /// In en, this message translates to:
  /// **'SMS is disabled for this appointment.'**
  String get smsOffForAppointment;

  /// No description provided for @disableReminder.
  ///
  /// In en, this message translates to:
  /// **'Disable Reminder'**
  String get disableReminder;

  /// No description provided for @reminderOffForAppointment.
  ///
  /// In en, this message translates to:
  /// **'Reminder notification is disabled for this appointment.'**
  String get reminderOffForAppointment;

  /// No description provided for @rescheduleAppointment.
  ///
  /// In en, this message translates to:
  /// **'Reschedule Appointment'**
  String get rescheduleAppointment;

  /// No description provided for @editAppointment.
  ///
  /// In en, this message translates to:
  /// **'Edit Appointment'**
  String get editAppointment;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @quickAppointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Appointment'**
  String get quickAppointmentTitle;

  /// No description provided for @quickAppointmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill customer and appointment info on one screen and save quickly.'**
  String get quickAppointmentSubtitle;

  /// No description provided for @customerInfo.
  ///
  /// In en, this message translates to:
  /// **'Customer Info'**
  String get customerInfo;

  /// No description provided for @appointmentInfo.
  ///
  /// In en, this message translates to:
  /// **'Appointment Info'**
  String get appointmentInfo;

  /// No description provided for @getAvailableTimes.
  ///
  /// In en, this message translates to:
  /// **'Get Available Times'**
  String get getAvailableTimes;

  /// No description provided for @setWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'Set Working Hours'**
  String get setWorkingHours;

  /// No description provided for @sendSms.
  ///
  /// In en, this message translates to:
  /// **'Send SMS'**
  String get sendSms;

  /// No description provided for @doNotSendSms.
  ///
  /// In en, this message translates to:
  /// **'Do not send SMS'**
  String get doNotSendSms;

  /// No description provided for @sendReminder.
  ///
  /// In en, this message translates to:
  /// **'Send Reminder'**
  String get sendReminder;

  /// No description provided for @doNotSendReminder.
  ///
  /// In en, this message translates to:
  /// **'Do not send reminder'**
  String get doNotSendReminder;

  /// No description provided for @googleLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get googleLoginButton;

  /// No description provided for @googleConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get googleConnecting;

  /// No description provided for @createAccountEmail.
  ///
  /// In en, this message translates to:
  /// **'Create account with email'**
  String get createAccountEmail;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @appointmentsListTab.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get appointmentsListTab;

  /// No description provided for @appointmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get appointmentsTitle;

  /// No description provided for @appointmentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No appointments yet.'**
  String get appointmentsEmpty;

  /// No description provided for @appointmentsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} records'**
  String appointmentsCountLabel(Object count);

  /// No description provided for @appointmentsFilterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by customer, date and time range'**
  String get appointmentsFilterSubtitle;

  /// No description provided for @appointmentsPackageRequired.
  ///
  /// In en, this message translates to:
  /// **'An active package or subscription is required for appointment actions. This check is separate from SMS sending; SMS balance is only used when an SMS or reminder is actually sent.'**
  String get appointmentsPackageRequired;

  /// No description provided for @appointmentsSessionMissingLogin.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get appointmentsSessionMissingLogin;

  /// No description provided for @appointmentsCountriesFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Countries could not be fetched (HTTP {status}).'**
  String appointmentsCountriesFetchFailedStatus(Object status);

  /// No description provided for @appointmentsCountriesFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Countries could not be fetched: {error}'**
  String appointmentsCountriesFetchFailed(Object error);

  /// No description provided for @appointmentsStatusesFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Statuses could not be fetched (HTTP {status}).'**
  String appointmentsStatusesFetchFailedStatus(Object status);

  /// No description provided for @appointmentsStatusesFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Statuses could not be fetched: {error}'**
  String appointmentsStatusesFetchFailed(Object error);

  /// No description provided for @appointmentsInvalidStartTime.
  ///
  /// In en, this message translates to:
  /// **'Invalid start time. Format HH:MM'**
  String get appointmentsInvalidStartTime;

  /// No description provided for @appointmentsInvalidEndTime.
  ///
  /// In en, this message translates to:
  /// **'Invalid end time. Format HH:MM'**
  String get appointmentsInvalidEndTime;

  /// No description provided for @appointmentsRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Name, lastname, date and time are required.'**
  String get appointmentsRequiredFields;

  /// No description provided for @appointmentsSelectAvailableTime.
  ///
  /// In en, this message translates to:
  /// **'Please select an available time.'**
  String get appointmentsSelectAvailableTime;

  /// No description provided for @appointmentsCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Appointment created.'**
  String get appointmentsCreateSuccess;

  /// No description provided for @appointmentsCreateFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be created (HTTP {status}).'**
  String appointmentsCreateFailedStatus(Object status);

  /// No description provided for @appointmentsCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be created: {error}'**
  String appointmentsCreateFailed(Object error);

  /// No description provided for @appointmentsEnterDateFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter a date first.'**
  String get appointmentsEnterDateFirst;

  /// No description provided for @appointmentsSlotsFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Time slots could not be fetched (HTTP {status}).'**
  String appointmentsSlotsFetchFailedStatus(Object status);

  /// No description provided for @appointmentsSlotsFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Time slots could not be fetched: {error}'**
  String appointmentsSlotsFetchFailed(Object error);

  /// No description provided for @appointmentsDateTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Date and time are required.'**
  String get appointmentsDateTimeRequired;

  /// No description provided for @appointmentsUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Appointment updated.'**
  String get appointmentsUpdateSuccess;

  /// No description provided for @appointmentsUpdateFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be updated (HTTP {status}).'**
  String appointmentsUpdateFailedStatus(Object status);

  /// No description provided for @appointmentsUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be updated: {error}'**
  String appointmentsUpdateFailed(Object error);

  /// No description provided for @appointmentsStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'Appointment status not found.'**
  String get appointmentsStatusMissing;

  /// No description provided for @appointmentsRebookSuccess.
  ///
  /// In en, this message translates to:
  /// **'New appointment created.'**
  String get appointmentsRebookSuccess;

  /// No description provided for @appointmentsInfoMissing.
  ///
  /// In en, this message translates to:
  /// **'Appointment info not found.'**
  String get appointmentsInfoMissing;

  /// No description provided for @appointmentsInfoFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Information could not be fetched (HTTP {status}).'**
  String appointmentsInfoFetchFailedStatus(Object status);

  /// No description provided for @appointmentsInfoFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Information could not be fetched: {error}'**
  String appointmentsInfoFetchFailed(Object error);

  /// No description provided for @appointmentsNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records found.'**
  String get appointmentsNoRecords;

  /// No description provided for @appointmentsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get appointmentsClose;

  /// No description provided for @appointmentsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get appointmentsClear;

  /// No description provided for @appointmentsCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get appointmentsCountry;

  /// No description provided for @appointmentsSelectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select country'**
  String get appointmentsSelectCountry;

  /// No description provided for @appointmentsFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get appointmentsFieldName;

  /// No description provided for @appointmentsFieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Alex'**
  String get appointmentsFieldNameHint;

  /// No description provided for @appointmentsFieldLastName.
  ///
  /// In en, this message translates to:
  /// **'Lastname'**
  String get appointmentsFieldLastName;

  /// No description provided for @appointmentsFieldLastNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Brown'**
  String get appointmentsFieldLastNameHint;

  /// No description provided for @appointmentsFieldNameFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Customer name'**
  String get appointmentsFieldNameFilterHint;

  /// No description provided for @appointmentsFieldLastNameFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Customer lastname'**
  String get appointmentsFieldLastNameFilterHint;

  /// No description provided for @appointmentsFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get appointmentsFieldPhone;

  /// No description provided for @appointmentsFieldPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 5554443322'**
  String get appointmentsFieldPhoneHint;

  /// No description provided for @appointmentsFieldEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get appointmentsFieldEmailHint;

  /// No description provided for @appointmentsStatusSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Select status'**
  String get appointmentsStatusSelectHint;

  /// No description provided for @appointmentsStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get appointmentsStartDate;

  /// No description provided for @appointmentsEndDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get appointmentsEndDate;

  /// No description provided for @appointmentsStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get appointmentsStartTime;

  /// No description provided for @appointmentsEndTime.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get appointmentsEndTime;

  /// No description provided for @appointmentsBuyPackage.
  ///
  /// In en, this message translates to:
  /// **'Buy Package'**
  String get appointmentsBuyPackage;

  /// No description provided for @appointmentsFirstAppointment.
  ///
  /// In en, this message translates to:
  /// **'Is this first appointment?'**
  String get appointmentsFirstAppointment;

  /// No description provided for @appointmentsReminderDisableTitle.
  ///
  /// In en, this message translates to:
  /// **'Do not send reminder'**
  String get appointmentsReminderDisableTitle;

  /// No description provided for @appointmentsSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get appointmentsSubmitting;

  /// No description provided for @appointmentsCustomerPreviewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Customer preview'**
  String get appointmentsCustomerPreviewTooltip;

  /// No description provided for @appointmentsRebookTooltip.
  ///
  /// In en, this message translates to:
  /// **'Rebook appointment'**
  String get appointmentsRebookTooltip;

  /// No description provided for @appointmentsEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get appointmentsEditTooltip;

  /// No description provided for @appointmentsHomeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get appointmentsHomeTooltip;

  /// No description provided for @iosSmsPurchaseRestrictionMessage.
  ///
  /// In en, this message translates to:
  /// **'SMS package purchasing is not supported in the iOS app due to Apple App Store policies.\nPurchases can be completed on the website.'**
  String get iosSmsPurchaseRestrictionMessage;

  /// No description provided for @appointmentsFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Could not fetch appointments (HTTP {status}).'**
  String appointmentsFetchFailedStatus(Object status);

  /// No description provided for @appointmentsFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not fetch appointments: {error}'**
  String appointmentsFetchFailed(Object error);

  /// No description provided for @calendarSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found.'**
  String get calendarSessionMissing;

  /// No description provided for @calendarFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Weekly calendar could not be loaded (HTTP {status}).'**
  String calendarFetchFailedStatus(Object status);

  /// No description provided for @calendarFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Weekly calendar could not be loaded: {error}'**
  String calendarFetchFailed(Object error);

  /// No description provided for @calendarUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Unexpected response format.'**
  String get calendarUnexpected;

  /// No description provided for @calendarClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get calendarClosed;

  /// No description provided for @calendarCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get calendarCustomer;

  /// No description provided for @calendarWorkingHoursPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please set your working hours.'**
  String get calendarWorkingHoursPrompt;

  /// No description provided for @calendarWorkingHoursButton.
  ///
  /// In en, this message translates to:
  /// **'Set working hours'**
  String get calendarWorkingHoursButton;

  /// No description provided for @calendarSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please log in again.'**
  String get calendarSessionExpired;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Calendar'**
  String get calendarTitle;

  /// No description provided for @calendarPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get calendarPrev;

  /// No description provided for @calendarToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarToday;

  /// No description provided for @calendarNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get calendarNext;

  /// No description provided for @calendarLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get calendarLoading;

  /// No description provided for @calendarNoData.
  ///
  /// In en, this message translates to:
  /// **'No data for this week.'**
  String get calendarNoData;

  /// No description provided for @calendarSlotsFilled.
  ///
  /// In en, this message translates to:
  /// **'{booked}/{total} slots filled'**
  String calendarSlotsFilled(Object booked, Object total);

  /// No description provided for @calendarAddAppointment.
  ///
  /// In en, this message translates to:
  /// **'Add appointment'**
  String get calendarAddAppointment;

  /// No description provided for @calendarGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get calendarGuideTitle;

  /// No description provided for @calendarPerson.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get calendarPerson;

  /// No description provided for @calendarExistingPerson.
  ///
  /// In en, this message translates to:
  /// **'Existing Person'**
  String get calendarExistingPerson;

  /// No description provided for @calendarNewPerson.
  ///
  /// In en, this message translates to:
  /// **'New Person'**
  String get calendarNewPerson;

  /// No description provided for @calendarSelectPerson.
  ///
  /// In en, this message translates to:
  /// **'Please select a person'**
  String get calendarSelectPerson;

  /// No description provided for @calendarDateTimeSection.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get calendarDateTimeSection;

  /// No description provided for @calendarNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note...'**
  String get calendarNoteHint;

  /// No description provided for @calendarSlotBusy.
  ///
  /// In en, this message translates to:
  /// **'Selected time slot is full.'**
  String get calendarSlotBusy;

  /// No description provided for @appointmentsConsecutiveSlotsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No consecutive available slots were found. Please update your time selection.'**
  String get appointmentsConsecutiveSlotsUnavailable;

  /// No description provided for @commonForbiddenAction.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission for this action.'**
  String get commonForbiddenAction;

  /// No description provided for @commonHolidayDateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected date falls on a holiday.'**
  String get commonHolidayDateUnavailable;

  /// No description provided for @calendarCustomerInfoMissing.
  ///
  /// In en, this message translates to:
  /// **'Person info not found.'**
  String get calendarCustomerInfoMissing;

  /// No description provided for @calendarAppointmentInfoMissing.
  ///
  /// In en, this message translates to:
  /// **'Appointment info not found.'**
  String get calendarAppointmentInfoMissing;

  /// No description provided for @calendarAppointmentStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'Appointment status not found.'**
  String get calendarAppointmentStatusMissing;

  /// No description provided for @calendarActionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get calendarActionNew;

  /// No description provided for @calendarActionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get calendarActionEdit;

  /// No description provided for @calendarFetchAvailableSlots.
  ///
  /// In en, this message translates to:
  /// **'Get available slots'**
  String get calendarFetchAvailableSlots;

  /// No description provided for @calendarDateHint.
  ///
  /// In en, this message translates to:
  /// **'Pick from calendar'**
  String get calendarDateHint;

  /// No description provided for @calendarTimeSlotHint.
  ///
  /// In en, this message translates to:
  /// **'Select slot'**
  String get calendarTimeSlotHint;

  /// No description provided for @calendarSelectDateFirst.
  ///
  /// In en, this message translates to:
  /// **'Select a date first.'**
  String get calendarSelectDateFirst;

  /// No description provided for @calendarDateTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Date and time are required.'**
  String get calendarDateTimeRequired;

  /// No description provided for @calendarCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'New appointment created.'**
  String get calendarCreateSuccess;

  /// No description provided for @calendarUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Appointment updated.'**
  String get calendarUpdateSuccess;

  /// No description provided for @calendarCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be created'**
  String get calendarCreateFailed;

  /// No description provided for @calendarUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointment could not be updated'**
  String get calendarUpdateFailed;

  /// No description provided for @dayMonShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get dayMonShort;

  /// No description provided for @dayTueShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get dayTueShort;

  /// No description provided for @dayWedShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get dayWedShort;

  /// No description provided for @dayThuShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get dayThuShort;

  /// No description provided for @dayFriShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get dayFriShort;

  /// No description provided for @daySatShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get daySatShort;

  /// No description provided for @daySunShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get daySunShort;

  /// No description provided for @dayMonFull.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get dayMonFull;

  /// No description provided for @dayTueFull.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get dayTueFull;

  /// No description provided for @dayWedFull.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get dayWedFull;

  /// No description provided for @dayThuFull.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get dayThuFull;

  /// No description provided for @dayFriFull.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get dayFriFull;

  /// No description provided for @daySatFull.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get daySatFull;

  /// No description provided for @daySunFull.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get daySunFull;

  /// No description provided for @calendarTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get calendarTimeLabel;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'Profile could not be saved.'**
  String get profileSaveError;

  /// No description provided for @profileSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get profileSessionMissing;

  /// No description provided for @profileFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Profile could not be loaded (HTTP {status}).'**
  String profileFetchFailedStatus(Object status);

  /// No description provided for @profileFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Profile could not be loaded: {error}'**
  String profileFetchFailed(Object error);

  /// No description provided for @profileAvatarTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Avatar must be smaller than 3MB.'**
  String get profileAvatarTooLarge;

  /// No description provided for @profileAvatarInvalidFormat.
  ///
  /// In en, this message translates to:
  /// **'Please upload JPG, PNG, or WEBP.'**
  String get profileAvatarInvalidFormat;

  /// No description provided for @profileAvatarPrepareFailed.
  ///
  /// In en, this message translates to:
  /// **'Avatar could not be prepared: {error}'**
  String profileAvatarPrepareFailed(Object error);

  /// No description provided for @profileUpdateFailedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Update failed.'**
  String get profileUpdateFailedGeneric;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Profile could not be updated: {error}'**
  String profileUpdateFailed(Object error);

  /// No description provided for @profilePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'New password and confirmation do not match.'**
  String get profilePasswordMismatch;

  /// No description provided for @profilePasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get profilePasswordUpdated;

  /// No description provided for @profilePasswordUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Password could not be updated.'**
  String get profilePasswordUpdateFailed;

  /// No description provided for @profilePasswordUpdateFailedWithError.
  ///
  /// In en, this message translates to:
  /// **'Password could not be updated: {error}'**
  String profilePasswordUpdateFailedWithError(Object error);

  /// No description provided for @profileAvatarUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload Avatar'**
  String get profileAvatarUpload;

  /// No description provided for @profileNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Name not set'**
  String get profileNameMissing;

  /// No description provided for @profileUsernamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'@user'**
  String get profileUsernamePlaceholder;

  /// No description provided for @profileInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile Information'**
  String get profileInfoTitle;

  /// No description provided for @profileFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileFieldName;

  /// No description provided for @profileFieldUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get profileFieldUsername;

  /// No description provided for @profileFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get profileFieldDescription;

  /// No description provided for @profileFieldFooter.
  ///
  /// In en, this message translates to:
  /// **'Footer'**
  String get profileFieldFooter;

  /// No description provided for @profileSeoSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'SEO'**
  String get profileSeoSectionTitle;

  /// No description provided for @profileSeoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Title, description and keywords'**
  String get profileSeoSubtitle;

  /// No description provided for @profileSeoTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get profileSeoTitleLabel;

  /// No description provided for @profileSeoDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get profileSeoDescriptionLabel;

  /// No description provided for @profileSeoKeywordsLabel.
  ///
  /// In en, this message translates to:
  /// **'Keywords'**
  String get profileSeoKeywordsLabel;

  /// No description provided for @profileSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get profileSaving;

  /// No description provided for @profilePasswordSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get profilePasswordSectionTitle;

  /// No description provided for @profilePasswordUpdatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Updated successfully'**
  String get profilePasswordUpdatedSubtitle;

  /// No description provided for @profileCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get profileCurrentPassword;

  /// No description provided for @profileNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get profileNewPassword;

  /// No description provided for @profileConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get profileConfirmPassword;

  /// No description provided for @profileChangePasswordSaving.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get profileChangePasswordSaving;

  /// No description provided for @profileChangePasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get profileChangePasswordButton;

  /// No description provided for @profileSmsCount.
  ///
  /// In en, this message translates to:
  /// **'SMS: {count}'**
  String profileSmsCount(Object count);

  /// No description provided for @myLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'My Links'**
  String get myLinksTitle;

  /// No description provided for @myLinksNewLink.
  ///
  /// In en, this message translates to:
  /// **'New Link'**
  String get myLinksNewLink;

  /// No description provided for @myLinksSearchType.
  ///
  /// In en, this message translates to:
  /// **'Search link type'**
  String get myLinksSearchType;

  /// No description provided for @myLinksNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get myLinksNoResults;

  /// No description provided for @myLinksLinkType.
  ///
  /// In en, this message translates to:
  /// **'Link Type'**
  String get myLinksLinkType;

  /// No description provided for @myLinksTypeMissing.
  ///
  /// In en, this message translates to:
  /// **'No link types found, please check settings.'**
  String get myLinksTypeMissing;

  /// No description provided for @myLinksTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get myLinksTitleLabel;

  /// No description provided for @myLinksUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get myLinksUrlLabel;

  /// No description provided for @myLinksColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get myLinksColorLabel;

  /// No description provided for @myLinksColorMissing.
  ///
  /// In en, this message translates to:
  /// **'No color list found.'**
  String get myLinksColorMissing;

  /// No description provided for @myLinksAddLink.
  ///
  /// In en, this message translates to:
  /// **'Add Link'**
  String get myLinksAddLink;

  /// No description provided for @myLinksSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get myLinksSaving;

  /// No description provided for @myLinksCreateRequired.
  ///
  /// In en, this message translates to:
  /// **'Token, type, and color are required to add a link.'**
  String get myLinksCreateRequired;

  /// No description provided for @myLinksCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Link added.'**
  String get myLinksCreateSuccess;

  /// No description provided for @myLinksCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Link could not be added.'**
  String get myLinksCreateFailed;

  /// No description provided for @myLinksCreateError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while adding the link.'**
  String get myLinksCreateError;

  /// No description provided for @myLinksTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Token not found.'**
  String get myLinksTokenMissing;

  /// No description provided for @myLinksDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Link deleted.'**
  String get myLinksDeleteSuccess;

  /// No description provided for @myLinksDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Link could not be deleted.'**
  String get myLinksDeleteFailed;

  /// No description provided for @myLinksDeleteError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while deleting the link.'**
  String get myLinksDeleteError;

  /// No description provided for @myLinksUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Link updated.'**
  String get myLinksUpdateSuccess;

  /// No description provided for @myLinksUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Link could not be updated.'**
  String get myLinksUpdateFailed;

  /// No description provided for @myLinksUpdateError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while updating the link.'**
  String get myLinksUpdateError;

  /// No description provided for @myLinksEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Link'**
  String get myLinksEditTitle;

  /// No description provided for @myLinksUpdateButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get myLinksUpdateButton;

  /// No description provided for @myLinksTypeFallback.
  ///
  /// In en, this message translates to:
  /// **'Type #{id}'**
  String myLinksTypeFallback(Object id);

  /// No description provided for @myLinksColorFallback.
  ///
  /// In en, this message translates to:
  /// **'Color #{id}'**
  String myLinksColorFallback(Object id);

  /// No description provided for @myLinksNoLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'No links yet'**
  String get myLinksNoLinksTitle;

  /// No description provided for @myLinksNoLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start by adding a new link'**
  String get myLinksNoLinksSubtitle;

  /// No description provided for @myLinksDebugTitle.
  ///
  /// In en, this message translates to:
  /// **'Missing data'**
  String get myLinksDebugTitle;

  /// No description provided for @myLinksDebugSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expected lists were not returned from API'**
  String get myLinksDebugSubtitle;

  /// No description provided for @myLinksDebugNoLinks.
  ///
  /// In en, this message translates to:
  /// **'⚠️ No links returned from API.'**
  String get myLinksDebugNoLinks;

  /// No description provided for @myLinksDebugNoTypes.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Link types returned empty.'**
  String get myLinksDebugNoTypes;

  /// No description provided for @myLinksDebugNoColors.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Color list returned empty.'**
  String get myLinksDebugNoColors;

  /// No description provided for @myLinksOrderSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving order...'**
  String get myLinksOrderSaving;

  /// No description provided for @myLinksShowForm.
  ///
  /// In en, this message translates to:
  /// **'Add New Link'**
  String get myLinksShowForm;

  /// No description provided for @myLinksHideForm.
  ///
  /// In en, this message translates to:
  /// **'Hide Form'**
  String get myLinksHideForm;

  /// No description provided for @themesTitle.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themesTitle;

  /// No description provided for @themesSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get themesSessionMissing;

  /// No description provided for @themesSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again.'**
  String get themesSessionExpired;

  /// No description provided for @themesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Themes could not be loaded: {error}'**
  String themesLoadFailed(Object error);

  /// No description provided for @themesPreviewError.
  ///
  /// In en, this message translates to:
  /// **'There was a problem loading the preview.'**
  String get themesPreviewError;

  /// No description provided for @themesSelectTheme.
  ///
  /// In en, this message translates to:
  /// **'Please select a theme.'**
  String get themesSelectTheme;

  /// No description provided for @themesSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Theme updated.'**
  String get themesSaveSuccess;

  /// No description provided for @themesSaveFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Theme could not be updated (HTTP {status}).'**
  String themesSaveFailedStatus(Object status);

  /// No description provided for @themesSaveError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while saving the theme: {error}'**
  String themesSaveError(Object error);

  /// No description provided for @themesRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get themesRefreshTooltip;

  /// No description provided for @themesRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get themesRetry;

  /// No description provided for @themesListTitle.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themesListTitle;

  /// No description provided for @themesNoThemes.
  ///
  /// In en, this message translates to:
  /// **'No themes available.'**
  String get themesNoThemes;

  /// No description provided for @themesLivePreview.
  ///
  /// In en, this message translates to:
  /// **'Live Preview'**
  String get themesLivePreview;

  /// No description provided for @themesSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get themesSaving;

  /// No description provided for @themesSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Theme'**
  String get themesSaveButton;

  /// No description provided for @themesPreviewPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select a theme to preview.'**
  String get themesPreviewPlaceholder;

  /// No description provided for @themesFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themesFallbackName;

  /// No description provided for @smsPacksTitle.
  ///
  /// In en, this message translates to:
  /// **'SMS Packs'**
  String get smsPacksTitle;

  /// No description provided for @smsPacksSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get smsPacksSessionMissing;

  /// No description provided for @smsPacksSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please log in again.'**
  String get smsPacksSessionExpired;

  /// No description provided for @smsPacksLoadFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Packages could not be fetched (HTTP {status}).'**
  String smsPacksLoadFailedStatus(Object status);

  /// No description provided for @smsPacksLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Packages could not be fetched: {error}'**
  String smsPacksLoadFailed(Object error);

  /// No description provided for @smsPacksCountriesFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Countries could not be fetched (HTTP {status}).'**
  String smsPacksCountriesFailedStatus(Object status);

  /// No description provided for @smsPacksCountriesFailed.
  ///
  /// In en, this message translates to:
  /// **'Countries could not be fetched: {error}'**
  String smsPacksCountriesFailed(Object error);

  /// No description provided for @smsPacksCitiesFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Cities could not be fetched (HTTP {status}).'**
  String smsPacksCitiesFailedStatus(Object status);

  /// No description provided for @smsPacksCitiesFailed.
  ///
  /// In en, this message translates to:
  /// **'Cities could not be fetched: {error}'**
  String smsPacksCitiesFailed(Object error);

  /// No description provided for @smsPacksDistrictsFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Districts could not be fetched (HTTP {status}).'**
  String smsPacksDistrictsFailedStatus(Object status);

  /// No description provided for @smsPacksDistrictsFailed.
  ///
  /// In en, this message translates to:
  /// **'Districts could not be fetched: {error}'**
  String smsPacksDistrictsFailed(Object error);

  /// No description provided for @smsPacksAddressesFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Addresses could not be fetched (HTTP {status}).'**
  String smsPacksAddressesFailedStatus(Object status);

  /// No description provided for @smsPacksAddressesFailed.
  ///
  /// In en, this message translates to:
  /// **'Addresses could not be fetched: {error}'**
  String smsPacksAddressesFailed(Object error);

  /// No description provided for @smsPacksContentMissing.
  ///
  /// In en, this message translates to:
  /// **'Content not found.'**
  String get smsPacksContentMissing;

  /// No description provided for @smsPacksContract.
  ///
  /// In en, this message translates to:
  /// **'Agreement'**
  String get smsPacksContract;

  /// No description provided for @smsPacksClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get smsPacksClose;

  /// No description provided for @smsPacksFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get smsPacksFeatures;

  /// No description provided for @smsPacksPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get smsPacksPlanMonthly;

  /// No description provided for @smsPacksPlanAnnual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get smsPacksPlanAnnual;

  /// No description provided for @smsPacksSelectPack.
  ///
  /// In en, this message translates to:
  /// **'Please select a pack.'**
  String get smsPacksSelectPack;

  /// No description provided for @smsPacksSelectCountry.
  ///
  /// In en, this message translates to:
  /// **'Please select a country.'**
  String get smsPacksSelectCountry;

  /// No description provided for @smsPacksSelectCity.
  ///
  /// In en, this message translates to:
  /// **'Please select a city.'**
  String get smsPacksSelectCity;

  /// No description provided for @smsPacksSelectDistrict.
  ///
  /// In en, this message translates to:
  /// **'Please select a district.'**
  String get smsPacksSelectDistrict;

  /// No description provided for @smsPacksNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty.'**
  String get smsPacksNameRequired;

  /// No description provided for @smsPacksLastNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Last name cannot be empty.'**
  String get smsPacksLastNameRequired;

  /// No description provided for @smsPacksPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone cannot be empty.'**
  String get smsPacksPhoneRequired;

  /// No description provided for @smsPacksAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Address cannot be empty.'**
  String get smsPacksAddressRequired;

  /// No description provided for @smsPacksAgreementRequired.
  ///
  /// In en, this message translates to:
  /// **'You must accept the purchase agreement.'**
  String get smsPacksAgreementRequired;

  /// No description provided for @smsPacksPurchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order created, redirecting to payment.'**
  String get smsPacksPurchaseSuccess;

  /// No description provided for @smsPacksPurchaseFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed (HTTP {status}).'**
  String smsPacksPurchaseFailedStatus(Object status);

  /// No description provided for @smsPacksPurchaseError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during purchase: {error}'**
  String smsPacksPurchaseError(Object error);

  /// No description provided for @smsPacksPaymentStartInvalid.
  ///
  /// In en, this message translates to:
  /// **'Payment page could not be opened, invalid response.'**
  String get smsPacksPaymentStartInvalid;

  /// No description provided for @smsPacksPaymentStartFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be started (HTTP {status}).'**
  String smsPacksPaymentStartFailedStatus(Object status);

  /// No description provided for @smsPacksPaymentStartError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while starting payment: {error}'**
  String smsPacksPaymentStartError(Object error);

  /// No description provided for @smsPacksPaymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment is being confirmed, please wait.'**
  String get smsPacksPaymentPending;

  /// No description provided for @smsPacksPaymentVerify403.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be verified (403).'**
  String get smsPacksPaymentVerify403;

  /// No description provided for @smsPacksPaymentVerify404.
  ///
  /// In en, this message translates to:
  /// **'Transaction not found (404).'**
  String get smsPacksPaymentVerify404;

  /// No description provided for @smsPacksPaymentVerifyFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be verified (HTTP {status}).'**
  String smsPacksPaymentVerifyFailedStatus(Object status);

  /// No description provided for @smsPacksPaymentVerifyError.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be verified: {error}'**
  String smsPacksPaymentVerifyError(Object error);

  /// No description provided for @smsPacksPaymentSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful'**
  String get smsPacksPaymentSuccessTitle;

  /// No description provided for @smsPacksPaymentPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Pending'**
  String get smsPacksPaymentPendingTitle;

  /// No description provided for @smsPacksPaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Failed'**
  String get smsPacksPaymentFailedTitle;

  /// No description provided for @smsPacksPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get smsPacksPaymentLabel;

  /// No description provided for @smsPacksPackLabel.
  ///
  /// In en, this message translates to:
  /// **'Pack'**
  String get smsPacksPackLabel;

  /// No description provided for @smsPacksTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get smsPacksTypeLabel;

  /// No description provided for @smsPacksAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get smsPacksAmountLabel;

  /// No description provided for @smsPacksInvoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice No'**
  String get smsPacksInvoiceLabel;

  /// No description provided for @smsPacksPaymentVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying payment...'**
  String get smsPacksPaymentVerifying;

  /// No description provided for @smsPacksGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get smsPacksGoHome;

  /// No description provided for @smsPacksRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get smsPacksRetry;

  /// No description provided for @smsPacksStepPack.
  ///
  /// In en, this message translates to:
  /// **'Pack'**
  String get smsPacksStepPack;

  /// No description provided for @smsPacksStepInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get smsPacksStepInfo;

  /// No description provided for @smsPacksStepSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get smsPacksStepSummary;

  /// No description provided for @smsPacksStepPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get smsPacksStepPayment;

  /// No description provided for @smsPacksNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get smsPacksNext;

  /// No description provided for @smsPacksBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get smsPacksBack;

  /// No description provided for @smsPacksBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get smsPacksBuy;

  /// No description provided for @smsPacksDetails.
  ///
  /// In en, this message translates to:
  /// **'See Features'**
  String get smsPacksDetails;

  /// No description provided for @smsPacksSelectButton.
  ///
  /// In en, this message translates to:
  /// **'Select Pack'**
  String get smsPacksSelectButton;

  /// No description provided for @smsPacksSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get smsPacksSelected;

  /// No description provided for @smsPacksRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get smsPacksRefresh;

  /// No description provided for @smsPacksSavedAddresses.
  ///
  /// In en, this message translates to:
  /// **'Saved Addresses'**
  String get smsPacksSavedAddresses;

  /// No description provided for @smsPacksNewAddress.
  ///
  /// In en, this message translates to:
  /// **'New Address'**
  String get smsPacksNewAddress;

  /// No description provided for @smsPacksAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Address Title'**
  String get smsPacksAddressTitle;

  /// No description provided for @smsPacksFirstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get smsPacksFirstName;

  /// No description provided for @smsPacksLastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get smsPacksLastName;

  /// No description provided for @smsPacksCompany.
  ///
  /// In en, this message translates to:
  /// **'Company (optional)'**
  String get smsPacksCompany;

  /// No description provided for @smsPacksEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get smsPacksEmail;

  /// No description provided for @smsPacksCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get smsPacksCountry;

  /// No description provided for @smsPacksCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get smsPacksCity;

  /// No description provided for @smsPacksDistrict.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get smsPacksDistrict;

  /// No description provided for @smsPacksPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get smsPacksPhone;

  /// No description provided for @smsPacksIdentity.
  ///
  /// In en, this message translates to:
  /// **'Identity No (optional)'**
  String get smsPacksIdentity;

  /// No description provided for @smsPacksTaxNumber.
  ///
  /// In en, this message translates to:
  /// **'Tax No (optional)'**
  String get smsPacksTaxNumber;

  /// No description provided for @smsPacksTaxOffice.
  ///
  /// In en, this message translates to:
  /// **'Tax Office'**
  String get smsPacksTaxOffice;

  /// No description provided for @smsPacksAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get smsPacksAddress;

  /// No description provided for @smsPacksPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get smsPacksPaymentMethod;

  /// No description provided for @smsPacksNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get smsPacksNote;

  /// No description provided for @smsPacksNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Note or special requests to add to invoice'**
  String get smsPacksNoteHint;

  /// No description provided for @smsPacksAgreementTitle.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the purchase agreement.'**
  String get smsPacksAgreementTitle;

  /// No description provided for @smsPacksPaymentSecurityNote.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions are purchased securely in the Liik app through the App Store or Google Play.'**
  String get smsPacksPaymentSecurityNote;

  /// No description provided for @smsPacksSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Summary'**
  String get smsPacksSummaryTitle;

  /// No description provided for @smsPacksSummaryPurchaseInfo.
  ///
  /// In en, this message translates to:
  /// **'Purchase Information'**
  String get smsPacksSummaryPurchaseInfo;

  /// No description provided for @smsPacksSmsLabel.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get smsPacksSmsLabel;

  /// No description provided for @smsPacksCompanyLabel.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get smsPacksCompanyLabel;

  /// No description provided for @smsPacksBuyerLabel.
  ///
  /// In en, this message translates to:
  /// **'Name Surname'**
  String get smsPacksBuyerLabel;

  /// No description provided for @smsPacksEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get smsPacksEmailLabel;

  /// No description provided for @smsPacksCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get smsPacksCountryLabel;

  /// No description provided for @smsPacksCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get smsPacksCityLabel;

  /// No description provided for @smsPacksDistrictLabel.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get smsPacksDistrictLabel;

  /// No description provided for @smsPacksPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get smsPacksPhoneLabel;

  /// No description provided for @smsPacksTaxNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax No'**
  String get smsPacksTaxNumberLabel;

  /// No description provided for @smsPacksTaxOfficeLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Office'**
  String get smsPacksTaxOfficeLabel;

  /// No description provided for @smsPacksIdentityLabel.
  ///
  /// In en, this message translates to:
  /// **'Identity No'**
  String get smsPacksIdentityLabel;

  /// No description provided for @smsPacksAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get smsPacksAddressLabel;

  /// No description provided for @smsPacksNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get smsPacksNoteLabel;

  /// No description provided for @smsPacksSubmitLabel.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get smsPacksSubmitLabel;

  /// No description provided for @smsPacksNoPacksForType.
  ///
  /// In en, this message translates to:
  /// **'No packs available for this type.'**
  String get smsPacksNoPacksForType;

  /// No description provided for @smsPacksPriceWithTax.
  ///
  /// In en, this message translates to:
  /// **'Incl. VAT ₺{price}'**
  String smsPacksPriceWithTax(Object price);

  /// No description provided for @smsPacksSmsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} SMS'**
  String smsPacksSmsCount(Object count);

  /// No description provided for @smsPacksSelectPackForSummary.
  ///
  /// In en, this message translates to:
  /// **'Please select a pack to see the summary.'**
  String get smsPacksSelectPackForSummary;

  /// No description provided for @smsPacksRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing...'**
  String get smsPacksRefreshing;

  /// No description provided for @smsPacksSavedAddressesLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved Addresses'**
  String get smsPacksSavedAddressesLabel;

  /// No description provided for @smsPacksSelectAddress.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get smsPacksSelectAddress;

  /// No description provided for @smsPacksPlanLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get smsPacksPlanLabel;

  /// No description provided for @smsPacksPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get smsPacksPriceLabel;

  /// No description provided for @smsPacksVatIncluded.
  ///
  /// In en, this message translates to:
  /// **'VAT Included'**
  String get smsPacksVatIncluded;

  /// No description provided for @smsPacksSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get smsPacksSubmitting;

  /// No description provided for @smsPacksAndroidOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchases in Android App'**
  String get smsPacksAndroidOnlyTitle;

  /// No description provided for @smsPacksAndroidOnlyMessage.
  ///
  /// In en, this message translates to:
  /// **'SMS package purchase steps are available only in the Android app. You can view packages on this device.'**
  String get smsPacksAndroidOnlyMessage;

  /// No description provided for @iosPacksPurchaseStreamError.
  ///
  /// In en, this message translates to:
  /// **'Apple purchase flow could not be monitored: {error}'**
  String iosPacksPurchaseStreamError(Object error);

  /// No description provided for @iosPacksPackIdMissing.
  ///
  /// In en, this message translates to:
  /// **'No ios_product_id was found for this package.'**
  String get iosPacksPackIdMissing;

  /// No description provided for @iosPacksPackDetailsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Package details could not be loaded: {error}'**
  String iosPacksPackDetailsLoadFailed(Object error);

  /// No description provided for @iosPacksPackDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} Package Details'**
  String iosPacksPackDetailsTitle(Object name);

  /// No description provided for @iosPacksNoPackDetails.
  ///
  /// In en, this message translates to:
  /// **'No details were found for this package.'**
  String get iosPacksNoPackDetails;

  /// No description provided for @iosPacksInvalidLink.
  ///
  /// In en, this message translates to:
  /// **'Invalid link: {value}'**
  String iosPacksInvalidLink(Object value);

  /// No description provided for @iosPacksLinkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Link could not be opened: {value}'**
  String iosPacksLinkOpenFailed(Object value);

  /// No description provided for @iosPacksStoreKitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'StoreKit unavailable. Device/App Store account may not be ready.'**
  String get iosPacksStoreKitUnavailable;

  /// No description provided for @iosPacksStoreProductNotFound.
  ///
  /// In en, this message translates to:
  /// **'App Store returned notFound for \"{productId}\".'**
  String iosPacksStoreProductNotFound(Object productId);

  /// No description provided for @iosPacksStoreProductMissing.
  ///
  /// In en, this message translates to:
  /// **'Product \"{productId}\" was not loaded from App Store.'**
  String iosPacksStoreProductMissing(Object productId);

  /// No description provided for @iosPacksPlanSparkHeadline.
  ///
  /// In en, this message translates to:
  /// **'Start clean and simple'**
  String get iosPacksPlanSparkHeadline;

  /// No description provided for @iosPacksPlanBoostHeadline.
  ///
  /// In en, this message translates to:
  /// **'Move faster with more flexibility'**
  String get iosPacksPlanBoostHeadline;

  /// No description provided for @iosPacksPlanPowerHeadline.
  ///
  /// In en, this message translates to:
  /// **'Built for a busier schedule'**
  String get iosPacksPlanPowerHeadline;

  /// No description provided for @iosPacksPlanPrimeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Full access for your premium flow'**
  String get iosPacksPlanPrimeHeadline;

  /// No description provided for @iosPacksPlanDefaultHeadline.
  ///
  /// In en, this message translates to:
  /// **'Choose the plan that fits your workflow'**
  String get iosPacksPlanDefaultHeadline;

  /// No description provided for @iosPacksSubscriptionGeneric.
  ///
  /// In en, this message translates to:
  /// **'subscription'**
  String get iosPacksSubscriptionGeneric;

  /// No description provided for @iosPacksBenefitAppointmentAccess.
  ///
  /// In en, this message translates to:
  /// **'Appointment actions stay active with your {duration} plan.'**
  String iosPacksBenefitAppointmentAccess(Object duration);

  /// No description provided for @iosPacksBenefitSecureCheckout.
  ///
  /// In en, this message translates to:
  /// **'Secure checkout is handled directly by Apple.'**
  String get iosPacksBenefitSecureCheckout;

  /// No description provided for @iosPacksBenefitManageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage renewal and cancellation from your App Store account.'**
  String get iosPacksBenefitManageSubscription;

  /// No description provided for @iosPacksAppleSubscription.
  ///
  /// In en, this message translates to:
  /// **'Apple subscription'**
  String get iosPacksAppleSubscription;

  /// No description provided for @iosPacksHeroDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick your billing period, review the price, and continue with a secure App Store purchase.'**
  String get iosPacksHeroDescription;

  /// No description provided for @iosPacksStoreProductUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This App Store product is not available. {diagnostic}'**
  String iosPacksStoreProductUnavailable(Object diagnostic);

  /// No description provided for @iosPacksPurchaseStartFailed.
  ///
  /// In en, this message translates to:
  /// **'The App Store purchase request could not be started.'**
  String get iosPacksPurchaseStartFailed;

  /// No description provided for @iosPacksPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'App Store purchase error: {error}'**
  String iosPacksPurchaseFailed(Object error);

  /// No description provided for @iosPacksRestoreStarted.
  ///
  /// In en, this message translates to:
  /// **'Restoring Apple purchases...'**
  String get iosPacksRestoreStarted;

  /// No description provided for @iosPacksRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore could not be started: {error}'**
  String iosPacksRestoreFailed(Object error);

  /// No description provided for @iosPacksRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Apple subscription restored.'**
  String get iosPacksRestoreSuccess;

  /// No description provided for @iosPacksPurchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Apple subscription purchased successfully.'**
  String get iosPacksPurchaseSuccess;

  /// No description provided for @iosPacksPurchaseUnknownError.
  ///
  /// In en, this message translates to:
  /// **'The App Store purchase failed.'**
  String get iosPacksPurchaseUnknownError;

  /// No description provided for @iosPacksPurchaseCancelled.
  ///
  /// In en, this message translates to:
  /// **'Purchase cancelled.'**
  String get iosPacksPurchaseCancelled;

  /// No description provided for @iosPacksUnavailableInStore.
  ///
  /// In en, this message translates to:
  /// **'Unavailable in App Store'**
  String get iosPacksUnavailableInStore;

  /// No description provided for @iosPacksDetailsButton.
  ///
  /// In en, this message translates to:
  /// **'Package details'**
  String get iosPacksDetailsButton;

  /// No description provided for @iosPacksNoProductsForType.
  ///
  /// In en, this message translates to:
  /// **'No products were found for this plan type.'**
  String get iosPacksNoProductsForType;

  /// No description provided for @iosPacksSelectedPlan.
  ///
  /// In en, this message translates to:
  /// **'Selected plan'**
  String get iosPacksSelectedPlan;

  /// No description provided for @iosPacksActivationInfo.
  ///
  /// In en, this message translates to:
  /// **'Instant activation after Apple purchase'**
  String get iosPacksActivationInfo;

  /// No description provided for @iosPacksAgreementDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get iosPacksAgreementDetails;

  /// No description provided for @iosPacksAppointmentPackageInfo.
  ///
  /// In en, this message translates to:
  /// **'Appointment actions use package access. SMS balance is only consumed when SMS or reminder sending is enabled.'**
  String get iosPacksAppointmentPackageInfo;

  /// No description provided for @iosPacksLegalConsent.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to the Terms of Use and Privacy Policy.'**
  String get iosPacksLegalConsent;

  /// No description provided for @iosPacksTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get iosPacksTermsOfUse;

  /// No description provided for @iosPacksPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get iosPacksPrivacyPolicy;

  /// No description provided for @iosPacksStoreUnavailableNow.
  ///
  /// In en, this message translates to:
  /// **'App Store products are not available right now.'**
  String get iosPacksStoreUnavailableNow;

  /// No description provided for @iosPacksRestoreInProgress.
  ///
  /// In en, this message translates to:
  /// **'Restoring…'**
  String get iosPacksRestoreInProgress;

  /// No description provided for @iosPacksRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get iosPacksRestore;

  /// No description provided for @ordersTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get ordersTitle;

  /// No description provided for @ordersSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please log in again.'**
  String get ordersSessionExpired;

  /// No description provided for @ordersSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get ordersSessionMissing;

  /// No description provided for @ordersFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Orders could not be fetched (HTTP {status}).'**
  String ordersFetchFailedStatus(Object status);

  /// No description provided for @ordersFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Orders could not be fetched: {error}'**
  String ordersFetchFailed(Object error);

  /// No description provided for @ordersRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get ordersRetry;

  /// No description provided for @ordersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No orders yet.'**
  String get ordersEmpty;

  /// No description provided for @ordersFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ordersFilterAll;

  /// No description provided for @ordersFilterPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get ordersFilterPaid;

  /// No description provided for @ordersFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get ordersFilterPending;

  /// No description provided for @ordersFilterFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get ordersFilterFailed;

  /// No description provided for @ordersPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get ordersPrev;

  /// No description provided for @ordersNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get ordersNext;

  /// No description provided for @ordersPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Page {current} / {total}'**
  String ordersPageLabel(Object current, Object total);

  /// No description provided for @ordersPack.
  ///
  /// In en, this message translates to:
  /// **'Pack'**
  String get ordersPack;

  /// No description provided for @ordersType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ordersType;

  /// No description provided for @ordersStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get ordersStatus;

  /// No description provided for @ordersAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get ordersAmount;

  /// No description provided for @ordersDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ordersDate;

  /// No description provided for @ordersTxnId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get ordersTxnId;

  /// No description provided for @ordersPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get ordersPrice;

  /// No description provided for @ordersTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get ordersTax;

  /// No description provided for @ordersTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get ordersTotal;

  /// No description provided for @ordersDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get ordersDetailTitle;

  /// No description provided for @ordersStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get ordersStatusPaid;

  /// No description provided for @ordersStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get ordersStatusPending;

  /// No description provided for @ordersStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get ordersStatusFailed;

  /// No description provided for @ordersStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ordersStatusCancelled;

  /// No description provided for @workingPrefsTitle.
  ///
  /// In en, this message translates to:
  /// **'Working Hours'**
  String get workingPrefsTitle;

  /// No description provided for @workingPrefsSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get workingPrefsSessionMissing;

  /// No description provided for @workingPrefsLoadFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Working hours could not be loaded (HTTP {status}).'**
  String workingPrefsLoadFailedStatus(Object status);

  /// No description provided for @workingPrefsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Working hours could not be loaded: {error}'**
  String workingPrefsLoadFailed(Object error);

  /// No description provided for @workingPrefsSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get workingPrefsSaveSuccess;

  /// No description provided for @workingPrefsSaveFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Could not be saved (HTTP {status}).'**
  String workingPrefsSaveFailedStatus(Object status);

  /// No description provided for @workingPrefsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not be saved: {error}'**
  String workingPrefsSaveFailed(Object error);

  /// No description provided for @workingPrefsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get workingPrefsRetry;

  /// No description provided for @workingPrefsFirstSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'First appointment session count'**
  String get workingPrefsFirstSessionTitle;

  /// No description provided for @workingPrefsSessionLabel.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get workingPrefsSessionLabel;

  /// No description provided for @workingPrefsSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get workingPrefsSelect;

  /// No description provided for @workingPrefsSessionOption.
  ///
  /// In en, this message translates to:
  /// **'{count} Session'**
  String workingPrefsSessionOption(Object count);

  /// No description provided for @workingPrefsDaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Working status and time ranges'**
  String get workingPrefsDaySubtitle;

  /// No description provided for @workingPrefsStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get workingPrefsStatusLabel;

  /// No description provided for @workingPrefsTimeSlotsLabel.
  ///
  /// In en, this message translates to:
  /// **'Time slots'**
  String get workingPrefsTimeSlotsLabel;

  /// No description provided for @workingPrefsWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get workingPrefsWorking;

  /// No description provided for @workingPrefsAddSlot.
  ///
  /// In en, this message translates to:
  /// **'Add time slot'**
  String get workingPrefsAddSlot;

  /// No description provided for @workingPrefsStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get workingPrefsStart;

  /// No description provided for @workingPrefsEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get workingPrefsEnd;

  /// No description provided for @workingPrefsPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period (minutes)'**
  String get workingPrefsPeriod;

  /// No description provided for @workingPrefsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get workingPrefsDelete;

  /// No description provided for @workingPrefsSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get workingPrefsSaving;

  /// No description provided for @workingPrefsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get workingPrefsSave;

  /// No description provided for @workingPrefsHolidaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get workingPrefsHolidaysTitle;

  /// No description provided for @workingPrefsHolidaysEmpty.
  ///
  /// In en, this message translates to:
  /// **'No holiday added yet.'**
  String get workingPrefsHolidaysEmpty;

  /// No description provided for @workingPrefsHolidayAdd.
  ///
  /// In en, this message translates to:
  /// **'Add holiday'**
  String get workingPrefsHolidayAdd;

  /// No description provided for @workingPrefsHolidayStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get workingPrefsHolidayStart;

  /// No description provided for @workingPrefsHolidayEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get workingPrefsHolidayEnd;

  /// No description provided for @workingPrefsHolidayReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get workingPrefsHolidayReason;

  /// No description provided for @workingPrefsTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Templates'**
  String get workingPrefsTemplatesTitle;

  /// No description provided for @workingPrefsTemplatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select a template to get started quickly'**
  String get workingPrefsTemplatesSubtitle;

  /// No description provided for @workingPrefsTemplatesApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get workingPrefsTemplatesApply;

  /// No description provided for @workingPrefsTemplatesApplied.
  ///
  /// In en, this message translates to:
  /// **'{name} template applied.'**
  String workingPrefsTemplatesApplied(String name);

  /// No description provided for @workingPrefsTemplatesConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply Template'**
  String get workingPrefsTemplatesConfirmTitle;

  /// No description provided for @workingPrefsTemplatesConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to apply this template? Your current working hours will be replaced.'**
  String get workingPrefsTemplatesConfirmBody;

  /// No description provided for @workingPrefsTemplatesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get workingPrefsTemplatesCancel;

  /// No description provided for @smsTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'SMS Templates'**
  String get smsTemplatesTitle;

  /// No description provided for @smsTemplatesSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get smsTemplatesSessionMissing;

  /// No description provided for @smsTemplatesFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Templates could not be loaded (HTTP {status}).'**
  String smsTemplatesFetchFailedStatus(Object status);

  /// No description provided for @smsTemplatesFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Templates could not be loaded: {error}'**
  String smsTemplatesFetchFailed(Object error);

  /// No description provided for @smsTemplatesUpdated.
  ///
  /// In en, this message translates to:
  /// **'SMS templates updated.'**
  String get smsTemplatesUpdated;

  /// No description provided for @smsTemplatesSaveFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Could not be saved (HTTP {status}).'**
  String smsTemplatesSaveFailedStatus(Object status);

  /// No description provided for @smsTemplatesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not be saved: {error}'**
  String smsTemplatesSaveFailed(Object error);

  /// No description provided for @smsTemplatesSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get smsTemplatesSelect;

  /// No description provided for @smsTemplatesNotFound.
  ///
  /// In en, this message translates to:
  /// **'No template found'**
  String get smsTemplatesNotFound;

  /// No description provided for @smsTemplatesCustomerTemplates.
  ///
  /// In en, this message translates to:
  /// **'Customer SMS Templates'**
  String get smsTemplatesCustomerTemplates;

  /// No description provided for @smsTemplatesSelectionId.
  ///
  /// In en, this message translates to:
  /// **'Selection ID: {id}'**
  String smsTemplatesSelectionId(Object id);

  /// No description provided for @smsTemplatesMain.
  ///
  /// In en, this message translates to:
  /// **'Main Message'**
  String get smsTemplatesMain;

  /// No description provided for @smsTemplatesReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get smsTemplatesReminder;

  /// No description provided for @smsTemplatesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get smsTemplatesCancel;

  /// No description provided for @smsTemplatesUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get smsTemplatesUpdate;

  /// No description provided for @smsTemplatesSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get smsTemplatesSave;

  /// No description provided for @smsTemplatesSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get smsTemplatesSaving;

  /// No description provided for @smsTemplatesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get smsTemplatesRefresh;

  /// No description provided for @smsTemplatesFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Template #{id}'**
  String smsTemplatesFallbackTitle(Object id);

  /// No description provided for @smsTemplatesGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Template Selection'**
  String get smsTemplatesGuideTitle;

  /// No description provided for @smsTemplatesGuideBody.
  ///
  /// In en, this message translates to:
  /// **'Select one SMS template for each category.'**
  String get smsTemplatesGuideBody;

  /// No description provided for @smsTemplatesGuideHint.
  ///
  /// In en, this message translates to:
  /// **'Tap cards to select templates. The selected card is highlighted and reflected in the live preview below.'**
  String get smsTemplatesGuideHint;

  /// No description provided for @smsTemplatesMainDescription.
  ///
  /// In en, this message translates to:
  /// **'Message sent when a new appointment is created.'**
  String get smsTemplatesMainDescription;

  /// No description provided for @smsTemplatesReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'Message sent as a reminder before the appointment.'**
  String get smsTemplatesReminderDescription;

  /// No description provided for @smsTemplatesCancelDescription.
  ///
  /// In en, this message translates to:
  /// **'Message sent when an appointment is cancelled.'**
  String get smsTemplatesCancelDescription;

  /// No description provided for @smsTemplatesUpdateDescription.
  ///
  /// In en, this message translates to:
  /// **'Message sent when appointment date/time is updated.'**
  String get smsTemplatesUpdateDescription;

  /// No description provided for @smsTemplatesPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Preview'**
  String get smsTemplatesPreviewTitle;

  /// No description provided for @smsTemplatesPreviewEmpty.
  ///
  /// In en, this message translates to:
  /// **'No template selected for this category yet.'**
  String get smsTemplatesPreviewEmpty;

  /// No description provided for @smsTemplatesSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get smsTemplatesSelected;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportTitle;

  /// No description provided for @supportSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get supportSessionMissing;

  /// No description provided for @supportFetchFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Support tickets could not be loaded (HTTP {status}).'**
  String supportFetchFailedStatus(Object status);

  /// No description provided for @supportFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Support tickets could not be loaded: {error}'**
  String supportFetchFailed(Object error);

  /// No description provided for @supportCreateValidation.
  ///
  /// In en, this message translates to:
  /// **'Title and message are required.'**
  String get supportCreateValidation;

  /// No description provided for @supportCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Support ticket created.'**
  String get supportCreateSuccess;

  /// No description provided for @supportCreateFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Ticket could not be created (HTTP {status}).'**
  String supportCreateFailedStatus(Object status);

  /// No description provided for @supportCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Ticket could not be created: {error}'**
  String supportCreateFailed(Object error);

  /// No description provided for @supportRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get supportRetry;

  /// No description provided for @supportEmpty.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any support tickets yet.'**
  String get supportEmpty;

  /// No description provided for @supportRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get supportRefresh;

  /// No description provided for @supportNewTicket.
  ///
  /// In en, this message translates to:
  /// **'New Support Ticket'**
  String get supportNewTicket;

  /// No description provided for @supportTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get supportTitleLabel;

  /// No description provided for @supportMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get supportMessageLabel;

  /// No description provided for @supportSending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get supportSending;

  /// No description provided for @supportSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get supportSend;

  /// No description provided for @supportTickets.
  ///
  /// In en, this message translates to:
  /// **'Support Tickets'**
  String get supportTickets;

  /// No description provided for @supportMessagesCount.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get supportMessagesCount;

  /// No description provided for @supportTicketDetail.
  ///
  /// In en, this message translates to:
  /// **'Support Detail'**
  String get supportTicketDetail;

  /// No description provided for @supportTicketNotFound.
  ///
  /// In en, this message translates to:
  /// **'Ticket not found.'**
  String get supportTicketNotFound;

  /// No description provided for @supportMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get supportMessages;

  /// No description provided for @supportStatusClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get supportStatusClosing;

  /// No description provided for @supportCloseTicket.
  ///
  /// In en, this message translates to:
  /// **'Close Ticket'**
  String get supportCloseTicket;

  /// No description provided for @supportCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Created: {date}'**
  String supportCreatedAt(Object date);

  /// No description provided for @supportSenderYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get supportSenderYou;

  /// No description provided for @supportSenderSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportSenderSupport;

  /// No description provided for @supportNoMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get supportNoMessages;

  /// No description provided for @supportReplyPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get supportReplyPlaceholder;

  /// No description provided for @supportReplyClosed.
  ///
  /// In en, this message translates to:
  /// **'This ticket is closed; you cannot send new messages.'**
  String get supportReplyClosed;

  /// No description provided for @supportReplySending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get supportReplySending;

  /// No description provided for @supportReplySend.
  ///
  /// In en, this message translates to:
  /// **'Send Reply'**
  String get supportReplySend;

  /// No description provided for @supportReplyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Message cannot be empty.'**
  String get supportReplyEmpty;

  /// No description provided for @supportReplySuccess.
  ///
  /// In en, this message translates to:
  /// **'Reply sent.'**
  String get supportReplySuccess;

  /// No description provided for @supportReplyFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Reply could not be sent (HTTP {status}).'**
  String supportReplyFailedStatus(Object status);

  /// No description provided for @supportReplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Reply could not be sent: {error}'**
  String supportReplyFailed(Object error);

  /// No description provided for @supportCloseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Ticket closed.'**
  String get supportCloseSuccess;

  /// No description provided for @supportCloseFailedStatus.
  ///
  /// In en, this message translates to:
  /// **'Ticket could not be closed (HTTP {status}).'**
  String supportCloseFailedStatus(Object status);

  /// No description provided for @supportCloseFailed.
  ///
  /// In en, this message translates to:
  /// **'Ticket could not be closed: {error}'**
  String supportCloseFailed(Object error);

  /// No description provided for @supportMessagesMeta.
  ///
  /// In en, this message translates to:
  /// **'{count} messages • {date}'**
  String supportMessagesMeta(Object count, Object date);

  /// No description provided for @supportStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get supportStatusOpen;

  /// No description provided for @supportStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get supportStatusPending;

  /// No description provided for @supportStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get supportStatusClosed;

  /// No description provided for @supportPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get supportPriority;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get profileLanguage;

  /// No description provided for @profileLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get profileLanguageEnglish;

  /// No description provided for @profileLanguageSaved.
  ///
  /// In en, this message translates to:
  /// **'Language updated.'**
  String get profileLanguageSaved;

  /// No description provided for @profileDeleteSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get profileDeleteSectionTitle;

  /// No description provided for @profileDeleteSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get profileDeleteSectionSubtitle;

  /// No description provided for @profileDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDeleteConfirmTitle;

  /// No description provided for @profileDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your account, public profile, customers, appointments and associated data will be permanently deleted. Minimal payment metadata may be retained for a limited period. This does not cancel your App Store or Google Play subscription; cancel it separately in your store settings. This action cannot be undone.'**
  String get profileDeleteConfirmBody;

  /// No description provided for @profileDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profileDeleteCancel;

  /// No description provided for @profileDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDeleteAction;

  /// No description provided for @profileDeleteProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get profileDeleteProcessing;

  /// No description provided for @profileDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account removed successfully.'**
  String get profileDeleteSuccess;

  /// No description provided for @profileDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Account deletion request failed.'**
  String get profileDeleteFailed;

  /// No description provided for @profileDeleteError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while deleting the account: {error}'**
  String profileDeleteError(Object error);

  /// No description provided for @dashboardNoActivePackage.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have an active package. Please buy a package for SMS operations.'**
  String get dashboardNoActivePackage;

  /// No description provided for @dashboardBuyPackage.
  ///
  /// In en, this message translates to:
  /// **'Buy Package'**
  String get dashboardBuyPackage;

  /// No description provided for @aiProfileBannerBadge.
  ///
  /// In en, this message translates to:
  /// **'Liik AI Assistant'**
  String get aiProfileBannerBadge;

  /// No description provided for @aiProfileBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create AI Profile'**
  String get aiProfileBannerTitle;

  /// No description provided for @aiProfileBannerDesc.
  ///
  /// In en, this message translates to:
  /// **'AI writes the profile that turns your followers into appointments — you just share your expertise.'**
  String get aiProfileBannerDesc;

  /// No description provided for @aiProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Profile'**
  String get aiProfileTitle;

  /// No description provided for @aiProfileAiBadge.
  ///
  /// In en, this message translates to:
  /// **'Liik AI Assistant'**
  String get aiProfileAiBadge;

  /// No description provided for @aiProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Build your professional profile in seconds'**
  String get aiProfileSubtitle;

  /// No description provided for @aiProfileLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading AI Profile...'**
  String get aiProfileLoading;

  /// No description provided for @aiProfileRetry.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get aiProfileRetry;

  /// No description provided for @aiProfileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get aiProfileSave;

  /// No description provided for @aiProfileSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get aiProfileSaving;

  /// No description provided for @aiProfileTabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get aiProfileTabProfile;

  /// No description provided for @aiProfileTabLinks.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get aiProfileTabLinks;

  /// No description provided for @aiProfileTabTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get aiProfileTabTheme;

  /// No description provided for @aiProfileRemainingNone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get aiProfileRemainingNone;

  /// No description provided for @aiProfileGenerateTitle.
  ///
  /// In en, this message translates to:
  /// **'Generate with AI'**
  String get aiProfileGenerateTitle;

  /// No description provided for @aiProfileGenerateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in your details and let AI create your profile'**
  String get aiProfileGenerateSubtitle;

  /// No description provided for @aiProfileGenerateButton.
  ///
  /// In en, this message translates to:
  /// **'Generate with AI'**
  String get aiProfileGenerateButton;

  /// No description provided for @aiProfileGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating...'**
  String get aiProfileGenerating;

  /// No description provided for @aiProfileGenerateLocked.
  ///
  /// In en, this message translates to:
  /// **'No AI generation credits left'**
  String get aiProfileGenerateLocked;

  /// No description provided for @aiProfileGenerateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your profile is ready!'**
  String get aiProfileGenerateSuccess;

  /// No description provided for @aiProfileGenerateSuccessHint.
  ///
  /// In en, this message translates to:
  /// **'You can edit the content below'**
  String get aiProfileGenerateSuccessHint;

  /// No description provided for @aiProfileMsgAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing your profile...'**
  String get aiProfileMsgAnalyzing;

  /// No description provided for @aiProfileMsgPreparing.
  ///
  /// In en, this message translates to:
  /// **'Crafting content for your profession...'**
  String get aiProfileMsgPreparing;

  /// No description provided for @aiProfileMsgSelecting.
  ///
  /// In en, this message translates to:
  /// **'Picking the best expressions...'**
  String get aiProfileMsgSelecting;

  /// No description provided for @aiProfileMsgSeo.
  ///
  /// In en, this message translates to:
  /// **'Applying SEO optimization...'**
  String get aiProfileMsgSeo;

  /// No description provided for @aiProfileMsgFinalizing.
  ///
  /// In en, this message translates to:
  /// **'Adding the finishing touches...'**
  String get aiProfileMsgFinalizing;

  /// No description provided for @aiProfileMsgWait.
  ///
  /// In en, this message translates to:
  /// **'This may take a few seconds'**
  String get aiProfileMsgWait;

  /// No description provided for @aiProfileFieldProfession.
  ///
  /// In en, this message translates to:
  /// **'Profession *'**
  String get aiProfileFieldProfession;

  /// No description provided for @aiProfileFieldProfessionError.
  ///
  /// In en, this message translates to:
  /// **'Please select a profession'**
  String get aiProfileFieldProfessionError;

  /// No description provided for @aiProfileFieldExpertise.
  ///
  /// In en, this message translates to:
  /// **'Area of Expertise *'**
  String get aiProfileFieldExpertise;

  /// No description provided for @aiProfileFieldExpertiseHint.
  ///
  /// In en, this message translates to:
  /// **'Sports nutrition, weight management'**
  String get aiProfileFieldExpertiseHint;

  /// No description provided for @aiProfileFieldExpertiseError.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get aiProfileFieldExpertiseError;

  /// No description provided for @aiProfileFieldAudience.
  ///
  /// In en, this message translates to:
  /// **'Target Audience *'**
  String get aiProfileFieldAudience;

  /// No description provided for @aiProfileFieldAudienceHint.
  ///
  /// In en, this message translates to:
  /// **'Adults who want to get fit'**
  String get aiProfileFieldAudienceHint;

  /// No description provided for @aiProfileFieldAudienceError.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get aiProfileFieldAudienceError;

  /// No description provided for @aiProfileFieldExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience (years)'**
  String get aiProfileFieldExperience;

  /// No description provided for @aiProfileFieldExperienceHint.
  ///
  /// In en, this message translates to:
  /// **'0–50'**
  String get aiProfileFieldExperienceHint;

  /// No description provided for @aiProfileFieldExperienceError.
  ///
  /// In en, this message translates to:
  /// **'Must be between 0 and 50'**
  String get aiProfileFieldExperienceError;

  /// No description provided for @aiProfileFieldTone.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get aiProfileFieldTone;

  /// No description provided for @aiProfileFieldAchievement.
  ///
  /// In en, this message translates to:
  /// **'Achievement / Membership'**
  String get aiProfileFieldAchievement;

  /// No description provided for @aiProfileFieldAchievementHint.
  ///
  /// In en, this message translates to:
  /// **'Professional association'**
  String get aiProfileFieldAchievementHint;

  /// No description provided for @aiProfileFieldNote.
  ///
  /// In en, this message translates to:
  /// **'Additional Note'**
  String get aiProfileFieldNote;

  /// No description provided for @aiProfileFieldNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Keep it short and clear'**
  String get aiProfileFieldNoteHint;

  /// No description provided for @aiProfileFieldBio.
  ///
  /// In en, this message translates to:
  /// **'Bio / Description (min 20 chars)'**
  String get aiProfileFieldBio;

  /// No description provided for @aiProfileFieldFooter.
  ///
  /// In en, this message translates to:
  /// **'Footer'**
  String get aiProfileFieldFooter;

  /// No description provided for @aiProfileSectionSeo.
  ///
  /// In en, this message translates to:
  /// **'SEO Settings'**
  String get aiProfileSectionSeo;

  /// No description provided for @aiProfileFieldSeoTitle.
  ///
  /// In en, this message translates to:
  /// **'SEO Title (max 70)'**
  String get aiProfileFieldSeoTitle;

  /// No description provided for @aiProfileFieldSeoDesc.
  ///
  /// In en, this message translates to:
  /// **'Meta Description (max 170)'**
  String get aiProfileFieldSeoDesc;

  /// No description provided for @aiProfileFieldSeoKeywords.
  ///
  /// In en, this message translates to:
  /// **'Keywords — separate with commas (max 300)'**
  String get aiProfileFieldSeoKeywords;

  /// No description provided for @aiProfileLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add URLs and toggle them on or off.'**
  String get aiProfileLinksSubtitle;

  /// No description provided for @aiProfileLinksSave.
  ///
  /// In en, this message translates to:
  /// **'Save Links'**
  String get aiProfileLinksSave;

  /// No description provided for @aiProfileLinksSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get aiProfileLinksSaving;

  /// No description provided for @aiProfileThemeNoPreview.
  ///
  /// In en, this message translates to:
  /// **'Select a theme.'**
  String get aiProfileThemeNoPreview;

  /// No description provided for @aiProfileThemeNoUser.
  ///
  /// In en, this message translates to:
  /// **'Could not load user info.'**
  String get aiProfileThemeNoUser;

  /// No description provided for @aiProfileReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Content is ready — don\'t forget to save!'**
  String get aiProfileReminderTitle;

  /// No description provided for @aiProfileReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the Save button in the top right'**
  String get aiProfileReminderSubtitle;

  /// No description provided for @aiProfileSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved!'**
  String get aiProfileSaveSuccess;

  /// No description provided for @aiProfileSaveBioMin.
  ///
  /// In en, this message translates to:
  /// **'Bio must be at least 20 characters.'**
  String get aiProfileSaveBioMin;

  /// No description provided for @aiProfileThemeApplied.
  ///
  /// In en, this message translates to:
  /// **'Theme applied.'**
  String get aiProfileThemeApplied;

  /// No description provided for @aiProfileLinksSaved.
  ///
  /// In en, this message translates to:
  /// **'Links saved.'**
  String get aiProfileLinksSaved;

  /// No description provided for @aiProfileLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Daily AI limit reached.'**
  String get aiProfileLimitReached;

  /// No description provided for @aiProfileValidationErrors.
  ///
  /// In en, this message translates to:
  /// **'Please fix the errors in the form.'**
  String get aiProfileValidationErrors;

  /// No description provided for @aiProfileSessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found. Please log in again.'**
  String get aiProfileSessionMissing;

  /// No description provided for @aiProfileRemainingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String aiProfileRemainingCount(Object count);

  /// No description provided for @aiProfileFetchError.
  ///
  /// In en, this message translates to:
  /// **'Could not load data (HTTP {status}).'**
  String aiProfileFetchError(Object status);

  /// No description provided for @aiProfileConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error: {error}'**
  String aiProfileConnectionError(Object error);

  /// No description provided for @aiProfileGenerateHttpError.
  ///
  /// In en, this message translates to:
  /// **'Generation failed (HTTP {status}).'**
  String aiProfileGenerateHttpError(Object status);

  /// No description provided for @aiProfileSaveHttpError.
  ///
  /// In en, this message translates to:
  /// **'Save failed (HTTP {status}).'**
  String aiProfileSaveHttpError(Object status);

  /// No description provided for @aiProfileThemeHttpError.
  ///
  /// In en, this message translates to:
  /// **'Could not save theme (HTTP {status}).'**
  String aiProfileThemeHttpError(Object status);

  /// No description provided for @aiProfileLinksHttpError.
  ///
  /// In en, this message translates to:
  /// **'Could not save links (HTTP {status}).'**
  String aiProfileLinksHttpError(Object status);

  /// No description provided for @onboardBadge1.
  ///
  /// In en, this message translates to:
  /// **'A SPACE OF YOUR OWN'**
  String get onboardBadge1;

  /// No description provided for @onboardBadge2.
  ///
  /// In en, this message translates to:
  /// **'SIMPLER SCHEDULING'**
  String get onboardBadge2;

  /// No description provided for @onboardBadge3.
  ///
  /// In en, this message translates to:
  /// **'READY TO SHARE'**
  String get onboardBadge3;

  /// No description provided for @onboardSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardSkip;

  /// No description provided for @onboardContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardContinue;

  /// No description provided for @onboardStart.
  ///
  /// In en, this message translates to:
  /// **'Get started with Liik'**
  String get onboardStart;

  /// No description provided for @onboardLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get onboardLogin;

  /// No description provided for @onboardPreviewName.
  ///
  /// In en, this message translates to:
  /// **'Hi, I’m Alex'**
  String get onboardPreviewName;

  /// No description provided for @onboardPreviewTagline.
  ///
  /// In en, this message translates to:
  /// **'Creating. Sharing. Connecting.'**
  String get onboardPreviewTagline;

  /// No description provided for @onboardPreviewExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore my world'**
  String get onboardPreviewExplore;

  /// No description provided for @onboardPreviewBook.
  ///
  /// In en, this message translates to:
  /// **'Let’s find a time'**
  String get onboardPreviewBook;

  /// No description provided for @onboardPreviewCall.
  ///
  /// In en, this message translates to:
  /// **'Discovery call'**
  String get onboardPreviewCall;

  /// No description provided for @onboardPreviewDuration.
  ///
  /// In en, this message translates to:
  /// **'30 min · Online'**
  String get onboardPreviewDuration;

  /// No description provided for @onboardPreviewReady.
  ///
  /// In en, this message translates to:
  /// **'Your bio link is ready'**
  String get onboardPreviewReady;

  /// No description provided for @onboardPreviewShareHint.
  ///
  /// In en, this message translates to:
  /// **'Add it to your profile. Get discovered.'**
  String get onboardPreviewShareHint;

  /// No description provided for @onboardPreviewConnections.
  ///
  /// In en, this message translates to:
  /// **'One link. New connections.'**
  String get onboardPreviewConnections;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account and pick up where you left off'**
  String get loginSubtitle;

  /// No description provided for @loginOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get loginOr;

  /// No description provided for @loginNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get loginNoAccount;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get registerConfirmPassword;

  /// No description provided for @registerUsername.
  ///
  /// In en, this message translates to:
  /// **'Username (optional)'**
  String get registerUsername;

  /// No description provided for @registerSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerSubmit;

  /// No description provided for @registerError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during registration.'**
  String get registerError;

  /// No description provided for @authTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Could not retrieve the sign-in token.'**
  String get authTokenMissing;

  /// No description provided for @authUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Sign-in was not authorized.'**
  String get authUnauthorized;

  /// No description provided for @authGoogleCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was cancelled.'**
  String get authGoogleCancelled;

  /// No description provided for @authGoogleTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Could not retrieve the Google sign-in token.'**
  String get authGoogleTokenMissing;

  /// No description provided for @verifyEmailPending.
  ///
  /// In en, this message translates to:
  /// **'Email not verified yet. Check your inbox.'**
  String get verifyEmailPending;

  /// No description provided for @authConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server.'**
  String get authConnectionError;

  /// No description provided for @verifyEmailResent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent again.'**
  String get verifyEmailResent;

  /// No description provided for @commonSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send.'**
  String get commonSendFailed;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailCheck.
  ///
  /// In en, this message translates to:
  /// **'I’ve verified my email'**
  String get verifyEmailCheck;

  /// No description provided for @verifyEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get verifyEmailResend;

  /// No description provided for @verifyEmailOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in with a different account'**
  String get verifyEmailOtherAccount;

  /// No description provided for @dashboardImageFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the image.'**
  String get dashboardImageFailed;

  /// No description provided for @commonNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get commonNoResults;

  /// No description provided for @dashboardPackageActivated.
  ///
  /// In en, this message translates to:
  /// **'Your package is active! 🎉'**
  String get dashboardPackageActivated;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get commonError;

  /// No description provided for @dashboardWelcomeGiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim your welcome gift'**
  String get dashboardWelcomeGiftTitle;

  /// No description provided for @dashboardWelcomeGiftDescription.
  ///
  /// In en, this message translates to:
  /// **'Complete the form to activate 100 free SMS for one month.'**
  String get dashboardWelcomeGiftDescription;

  /// No description provided for @commonChoose.
  ///
  /// In en, this message translates to:
  /// **'Select...'**
  String get commonChoose;

  /// No description provided for @dashboardCityRequired.
  ///
  /// In en, this message translates to:
  /// **'City *'**
  String get dashboardCityRequired;

  /// No description provided for @dashboardCityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. New York'**
  String get dashboardCityHint;

  /// No description provided for @dashboardInstagramOptional.
  ///
  /// In en, this message translates to:
  /// **'Instagram (optional)'**
  String get dashboardInstagramOptional;

  /// No description provided for @dashboardActivatePackage.
  ///
  /// In en, this message translates to:
  /// **'Activate package'**
  String get dashboardActivatePackage;

  /// No description provided for @dashboardWelcomeGiftBadge.
  ///
  /// In en, this message translates to:
  /// **'WELCOME GIFT'**
  String get dashboardWelcomeGiftBadge;

  /// No description provided for @dashboardWelcomeGiftOffer.
  ///
  /// In en, this message translates to:
  /// **'100 free SMS for one month'**
  String get dashboardWelcomeGiftOffer;

  /// No description provided for @dashboardWelcomeGiftHint.
  ///
  /// In en, this message translates to:
  /// **'Your gift is waiting. Complete the form to activate it.'**
  String get dashboardWelcomeGiftHint;

  /// No description provided for @dashboardReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Liik?'**
  String get dashboardReviewTitle;

  /// No description provided for @dashboardReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Your review helps us grow.'**
  String get dashboardReviewHint;

  /// No description provided for @dashboardReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Rate Liik'**
  String get dashboardReviewAction;

  /// No description provided for @commonView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get commonView;

  /// No description provided for @dashboardTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get dashboardTopUp;

  /// No description provided for @dashboardFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'How is your Liik experience?'**
  String get dashboardFeedbackTitle;

  /// No description provided for @dashboardFeedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Share your experience to help us improve.'**
  String get dashboardFeedbackHint;

  /// No description provided for @dashboardFeedbackComment.
  ///
  /// In en, this message translates to:
  /// **'Your comment (optional)...'**
  String get dashboardFeedbackComment;

  /// No description provided for @dashboardFeedbackSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit review'**
  String get dashboardFeedbackSubmit;

  /// No description provided for @commonNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get commonNotNow;

  /// No description provided for @ratingVeryBad.
  ///
  /// In en, this message translates to:
  /// **'Very bad'**
  String get ratingVeryBad;

  /// No description provided for @ratingBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get ratingBad;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingGood;

  /// No description provided for @ratingExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent!'**
  String get ratingExcellent;

  /// No description provided for @ratingSelect.
  ///
  /// In en, this message translates to:
  /// **'Select a rating'**
  String get ratingSelect;

  /// No description provided for @workingTemplateAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get workingTemplateAfternoon;

  /// No description provided for @workingTemplateEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get workingTemplateEvening;

  /// No description provided for @announcementWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get announcementWarning;

  /// No description provided for @announcementUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get announcementUpdate;

  /// No description provided for @announcementConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error.'**
  String get announcementConnectionError;

  /// No description provided for @announcementReadAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get announcementReadAll;

  /// No description provided for @announcementEmpty.
  ///
  /// In en, this message translates to:
  /// **'No announcements yet'**
  String get announcementEmpty;

  /// No description provided for @announcementDownload.
  ///
  /// In en, this message translates to:
  /// **'Download update'**
  String get announcementDownload;

  /// No description provided for @blogTitle.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get blogTitle;

  /// No description provided for @blogViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get blogViewAll;

  /// No description provided for @blogLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load articles.'**
  String get blogLoadFailed;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @blogEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'No articles in this category yet'**
  String get blogEmptyCategory;

  /// No description provided for @blogReadMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get blogReadMore;

  /// No description provided for @aiProfileBioPreview.
  ///
  /// In en, this message translates to:
  /// **'Bio page preview'**
  String get aiProfileBioPreview;

  /// No description provided for @aiProfileConversionPage.
  ///
  /// In en, this message translates to:
  /// **'My booking page'**
  String get aiProfileConversionPage;

  /// No description provided for @aiProfileConversionHint.
  ///
  /// In en, this message translates to:
  /// **'Turn followers into bookings'**
  String get aiProfileConversionHint;

  /// No description provided for @aiProfilePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Page title'**
  String get aiProfilePageTitle;

  /// No description provided for @aiProfileMetaPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your meta description appears here. Describe your page for search results.'**
  String get aiProfileMetaPlaceholder;

  /// No description provided for @aiProfileGooglePreview.
  ///
  /// In en, this message translates to:
  /// **'Google search preview'**
  String get aiProfileGooglePreview;

  /// No description provided for @aiProfileIncompleteResponse.
  ///
  /// In en, this message translates to:
  /// **'The AI response is incomplete. Your existing content was kept. Please try again.'**
  String get aiProfileIncompleteResponse;

  /// No description provided for @aiProfileSeoScore.
  ///
  /// In en, this message translates to:
  /// **'SEO Score:'**
  String get aiProfileSeoScore;

  /// No description provided for @aiProfileSeoWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get aiProfileSeoWeak;

  /// No description provided for @aiProfileSeoExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get aiProfileSeoExcellent;

  /// No description provided for @aiProfileThemeAutoSave.
  ///
  /// In en, this message translates to:
  /// **'Tap a theme to save it automatically'**
  String get aiProfileThemeAutoSave;

  /// No description provided for @aiProfileEditLinks.
  ///
  /// In en, this message translates to:
  /// **'Edit my links'**
  String get aiProfileEditLinks;

  /// No description provided for @aiProfilePreviewLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading preview...'**
  String get aiProfilePreviewLoading;

  /// No description provided for @aiProfilePreviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load preview'**
  String get aiProfilePreviewFailed;

  /// No description provided for @professionTrainer.
  ///
  /// In en, this message translates to:
  /// **'Personal trainer'**
  String get professionTrainer;

  /// No description provided for @professionBeautician.
  ///
  /// In en, this message translates to:
  /// **'Beauty professional'**
  String get professionBeautician;

  /// No description provided for @professionCoach.
  ///
  /// In en, this message translates to:
  /// **'Coach & consultant'**
  String get professionCoach;

  /// No description provided for @aiProfileProfessionTemplate.
  ///
  /// In en, this message translates to:
  /// **'Quick start for your profession'**
  String get aiProfileProfessionTemplate;

  /// No description provided for @aiProfileReorderLinks.
  ///
  /// In en, this message translates to:
  /// **'Drag and drop to reorder active links'**
  String get aiProfileReorderLinks;

  /// No description provided for @appointmentDateTimeHeading.
  ///
  /// In en, this message translates to:
  /// **'DATE & TIME'**
  String get appointmentDateTimeHeading;

  /// No description provided for @authRegisterFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed (HTTP {status}).'**
  String authRegisterFailed(int status);

  /// No description provided for @authLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed (HTTP {status}).'**
  String authLoginFailed(int status);

  /// No description provided for @authGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed (HTTP {status}).'**
  String authGoogleFailed(int status);

  /// No description provided for @authConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server: {error}'**
  String authConnectionFailed(String error);

  /// No description provided for @authGoogleError.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed: {error}'**
  String authGoogleError(String error);

  /// No description provided for @authAppleError.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in failed: {error}'**
  String authAppleError(String error);

  /// No description provided for @verifyEmailFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check verification (HTTP {status}).'**
  String verifyEmailFailed(int status);

  /// No description provided for @verifyEmailDescription.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to {email}. Open the link, then tap the button below.'**
  String verifyEmailDescription(String email);

  /// No description provided for @verifyEmailResendCountdown.
  ///
  /// In en, this message translates to:
  /// **'Resend ({seconds}s)'**
  String verifyEmailResendCountdown(int seconds);

  /// No description provided for @announcementInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get announcementInfo;

  /// No description provided for @announcementPromo.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get announcementPromo;

  /// No description provided for @announcementFeature.
  ///
  /// In en, this message translates to:
  /// **'New feature'**
  String get announcementFeature;

  /// No description provided for @announcementTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcement'**
  String get announcementTitle;

  /// No description provided for @announcementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcementsTitle;

  /// No description provided for @ratingAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get ratingAverage;

  /// No description provided for @workingTemplateStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get workingTemplateStandard;

  /// No description provided for @workingTemplateExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get workingTemplateExpert;

  /// No description provided for @workingTemplateWeekend.
  ///
  /// In en, this message translates to:
  /// **'Weekend'**
  String get workingTemplateWeekend;

  /// No description provided for @professionDietitian.
  ///
  /// In en, this message translates to:
  /// **'Dietitian'**
  String get professionDietitian;

  /// No description provided for @professionPsychologist.
  ///
  /// In en, this message translates to:
  /// **'Psychologist'**
  String get professionPsychologist;

  /// No description provided for @professionPhysiotherapist.
  ///
  /// In en, this message translates to:
  /// **'Physiotherapist'**
  String get professionPhysiotherapist;

  /// No description provided for @aiToneFriendly.
  ///
  /// In en, this message translates to:
  /// **'Friendly'**
  String get aiToneFriendly;

  /// No description provided for @aiToneFriendlyHint.
  ///
  /// In en, this message translates to:
  /// **'Warm, natural language'**
  String get aiToneFriendlyHint;

  /// No description provided for @aiToneProfessional.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get aiToneProfessional;

  /// No description provided for @aiToneProfessionalHint.
  ///
  /// In en, this message translates to:
  /// **'Formal and reassuring'**
  String get aiToneProfessionalHint;

  /// No description provided for @aiToneWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get aiToneWarm;

  /// No description provided for @aiToneWarmHint.
  ///
  /// In en, this message translates to:
  /// **'Empathetic and approachable'**
  String get aiToneWarmHint;

  /// No description provided for @linkLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get linkLocation;

  /// No description provided for @linkWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get linkWebsite;

  /// No description provided for @previewLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load preview: {error}'**
  String previewLoadError(String error);

  /// No description provided for @announcementLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load announcements (HTTP {status}).'**
  String announcementLoadFailed(int status);

  /// No description provided for @announcementMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String announcementMinutesAgo(int count);

  /// No description provided for @announcementHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} hr ago'**
  String announcementHoursAgo(int count);

  /// No description provided for @announcementDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String announcementDaysAgo(int count);

  /// No description provided for @dashboardLowSms.
  ///
  /// In en, this message translates to:
  /// **'Your SMS balance is low — {count} messages left.'**
  String dashboardLowSms(int count);

  /// No description provided for @workingTemplateStandardDescription.
  ///
  /// In en, this message translates to:
  /// **'Mon–Fri 09:00–12:00 / 13:00–17:00 · 20 min'**
  String get workingTemplateStandardDescription;

  /// No description provided for @workingTemplateAfternoonDescription.
  ///
  /// In en, this message translates to:
  /// **'Mon–Fri 13:00–17:00 · 20 min'**
  String get workingTemplateAfternoonDescription;

  /// No description provided for @workingTemplateExpertDescription.
  ///
  /// In en, this message translates to:
  /// **'Mon–Sat 09:00–12:00 / 13:00–17:00 · 20 min'**
  String get workingTemplateExpertDescription;

  /// No description provided for @workingTemplateEveningDescription.
  ///
  /// In en, this message translates to:
  /// **'Mon–Sat 17:00–21:00 · 45 min'**
  String get workingTemplateEveningDescription;

  /// No description provided for @workingTemplateWeekendDescription.
  ///
  /// In en, this message translates to:
  /// **'Sat–Sun 10:00–17:00 · 30 min'**
  String get workingTemplateWeekendDescription;

  /// No description provided for @loginWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome back.'**
  String get loginWelcome;

  /// No description provided for @loginWelcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Your links, your bookings, your next connection. All in one place.'**
  String get loginWelcomeDescription;

  /// No description provided for @loginEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get loginEmailHint;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// No description provided for @loginShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get loginHidePassword;

  /// No description provided for @loginEmailValidation.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get loginEmailValidation;

  /// No description provided for @loginPasswordValidation.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get loginPasswordValidation;

  /// No description provided for @loginApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get loginApple;

  /// No description provided for @dashboardWelcome.
  ///
  /// In en, this message translates to:
  /// **'Your day, connected.'**
  String get dashboardWelcome;

  /// No description provided for @dashboardBioHint.
  ///
  /// In en, this message translates to:
  /// **'One link for your world. Share it wherever people find you.'**
  String get dashboardBioHint;

  /// No description provided for @dashboardCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get dashboardCopyLink;

  /// No description provided for @dashboardBioEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your next connection starts here.'**
  String get dashboardBioEmptyTitle;

  /// No description provided for @dashboardBioEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Create your Liik page to bring your links and bookings together.'**
  String get dashboardBioEmptyHint;

  /// No description provided for @dashboardScheduleEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'A little room in your day. Add an appointment or share your booking page.'**
  String get dashboardScheduleEmptyHint;

  /// No description provided for @dashboardViewAppointments.
  ///
  /// In en, this message translates to:
  /// **'View appointments'**
  String get dashboardViewAppointments;

  /// No description provided for @dashboardAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'{count} new announcements'**
  String dashboardAnnouncements(int count);

  /// No description provided for @appointmentsHeading.
  ///
  /// In en, this message translates to:
  /// **'A little more organized.'**
  String get appointmentsHeading;

  /// No description provided for @appointmentsInView.
  ///
  /// In en, this message translates to:
  /// **'In this view'**
  String get appointmentsInView;

  /// No description provided for @appointmentsPlanRequired.
  ///
  /// In en, this message translates to:
  /// **'Your current plan does not include appointment management.'**
  String get appointmentsPlanRequired;

  /// No description provided for @calendarLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this week. Please try again.'**
  String get calendarLoadError;

  /// No description provided for @contactsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your people, all in one place. Keep details and appointments together.'**
  String get contactsSubtitle;

  /// No description provided for @contactsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get contactsAll;

  /// No description provided for @contactsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 contact} other{{count} contacts}}'**
  String contactsCount(int count);

  /// No description provided for @contactsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching contacts. Try another name, phone number or email.'**
  String get contactsNoResults;

  /// No description provided for @contactsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load contacts. Please try again.'**
  String get contactsLoadError;

  /// No description provided for @contactsSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save this contact. Please try again.'**
  String get contactsSaveError;

  /// No description provided for @contactsPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number with up to 15 digits.'**
  String get contactsPhoneInvalid;

  /// No description provided for @contactsEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get contactsEmailInvalid;

  /// No description provided for @linksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your links, your way. Bring everything you share onto your Liik page.'**
  String get linksSubtitle;

  /// No description provided for @linksFormSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a link type, add a destination and make it yours.'**
  String get linksFormSubtitle;

  /// No description provided for @linksOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the handle to change the order on your page.'**
  String get linksOrderHint;

  /// No description provided for @linksOrderError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the order. Your previous order has been restored.'**
  String get linksOrderError;

  /// No description provided for @linksLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your links.'**
  String get linksLoadError;

  /// No description provided for @linksRetryHint.
  ///
  /// In en, this message translates to:
  /// **'Please check your connection and try again.'**
  String get linksRetryHint;

  /// No description provided for @linksSettingsError.
  ///
  /// In en, this message translates to:
  /// **'Link types and colors could not be loaded. Please try again.'**
  String get linksSettingsError;

  /// No description provided for @linksDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this link?'**
  String get linksDeleteTitle;

  /// No description provided for @linksDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This link will be removed from your Liik page.'**
  String get linksDeleteBody;

  /// No description provided for @linksDestinationRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a destination for this link.'**
  String get linksDestinationRequired;

  /// No description provided for @linksTextTooLong.
  ///
  /// In en, this message translates to:
  /// **'Use 255 characters or fewer.'**
  String get linksTextTooLong;

  /// No description provided for @linksMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get linksMoveUp;

  /// No description provided for @linksMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get linksMoveDown;

  /// No description provided for @linksDrag.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get linksDrag;

  /// No description provided for @linksActions.
  ///
  /// In en, this message translates to:
  /// **'Link actions'**
  String get linksActions;

  /// No description provided for @themesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make your Liik page feel like you. Choose a theme and preview your look.'**
  String get themesSubtitle;

  /// No description provided for @themesCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current theme'**
  String get themesCurrent;

  /// No description provided for @themesUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Previewing a new theme · not saved yet'**
  String get themesUnsaved;

  /// No description provided for @themesApplied.
  ///
  /// In en, this message translates to:
  /// **'Theme applied'**
  String get themesApplied;

  /// No description provided for @themesRefreshPreview.
  ///
  /// In en, this message translates to:
  /// **'Refresh preview'**
  String get themesRefreshPreview;

  /// No description provided for @themesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load themes. Please try again.'**
  String get themesLoadError;

  /// No description provided for @themesSaveErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not save this theme. Please try again.'**
  String get themesSaveErrorMessage;

  /// No description provided for @themesViewPreview.
  ///
  /// In en, this message translates to:
  /// **'View preview'**
  String get themesViewPreview;

  /// No description provided for @profileTimezone.
  ///
  /// In en, this message translates to:
  /// **'Local time zone'**
  String get profileTimezone;

  /// No description provided for @profileTimezoneHint.
  ///
  /// In en, this message translates to:
  /// **'Your appointments and working hours use this time zone. Daylight saving changes are handled automatically.'**
  String get profileTimezoneHint;

  /// No description provided for @profileTimezoneSearch.
  ///
  /// In en, this message translates to:
  /// **'Search city or time zone'**
  String get profileTimezoneSearch;

  /// No description provided for @profileTimezoneLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load time zones. Please try again.'**
  String get profileTimezoneLoadError;

  /// No description provided for @supportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Need a hand? Talk to us and keep track of your support requests here.'**
  String get supportSubtitle;

  /// No description provided for @supportFormHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened and how we can help.'**
  String get supportFormHint;

  /// No description provided for @supportActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get supportActive;

  /// No description provided for @supportFinished.
  ///
  /// In en, this message translates to:
  /// **'Resolved & closed'**
  String get supportFinished;

  /// No description provided for @supportFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests in this category.'**
  String get supportFilterEmpty;

  /// No description provided for @supportLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load support requests. Please try again.'**
  String get supportLoadError;

  /// No description provided for @supportSendError.
  ///
  /// In en, this message translates to:
  /// **'Could not send your message. Please try again.'**
  String get supportSendError;

  /// No description provided for @supportCloseError.
  ///
  /// In en, this message translates to:
  /// **'Could not close this request. Please try again.'**
  String get supportCloseError;

  /// No description provided for @supportMessageTooShort.
  ///
  /// In en, this message translates to:
  /// **'Write at least 5 characters.'**
  String get supportMessageTooShort;

  /// No description provided for @supportReplyTooShort.
  ///
  /// In en, this message translates to:
  /// **'Write at least 2 characters.'**
  String get supportReplyTooShort;

  /// No description provided for @supportCloseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Close this request? You will no longer be able to reply to it.'**
  String get supportCloseConfirm;

  /// No description provided for @supportInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get supportInProgress;

  /// No description provided for @supportResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get supportResolved;

  /// No description provided for @supportPriorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low priority'**
  String get supportPriorityLow;

  /// No description provided for @supportPriorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Normal priority'**
  String get supportPriorityMedium;

  /// No description provided for @supportPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High priority'**
  String get supportPriorityHigh;

  /// No description provided for @supportPriorityUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get supportPriorityUrgent;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analyticsTitle;

  /// No description provided for @analyticsIntro.
  ///
  /// In en, this message translates to:
  /// **'See how people discover your profile and interact with your links.'**
  String get analyticsIntro;

  /// No description provided for @analyticsPeriod.
  ///
  /// In en, this message translates to:
  /// **'Reporting period'**
  String get analyticsPeriod;

  /// No description provided for @analyticsDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String analyticsDays(int count);

  /// No description provided for @analyticsOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get analyticsOverview;

  /// No description provided for @analyticsLinks.
  ///
  /// In en, this message translates to:
  /// **'Link performance'**
  String get analyticsLinks;

  /// No description provided for @analyticsAudience.
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get analyticsAudience;

  /// No description provided for @analyticsConversions.
  ///
  /// In en, this message translates to:
  /// **'Click-through'**
  String get analyticsConversions;

  /// No description provided for @analyticsClicks.
  ///
  /// In en, this message translates to:
  /// **'Link clicks'**
  String get analyticsClicks;

  /// No description provided for @analyticsVisitors.
  ///
  /// In en, this message translates to:
  /// **'Unique visitors'**
  String get analyticsVisitors;

  /// No description provided for @analyticsUniqueClicks.
  ///
  /// In en, this message translates to:
  /// **'Unique clickers'**
  String get analyticsUniqueClicks;

  /// No description provided for @analyticsRate.
  ///
  /// In en, this message translates to:
  /// **'Click-through rate'**
  String get analyticsRate;

  /// No description provided for @analyticsRedirects.
  ///
  /// In en, this message translates to:
  /// **'Redirect page views'**
  String get analyticsRedirects;

  /// No description provided for @analyticsPrevious.
  ///
  /// In en, this message translates to:
  /// **'vs. previous period'**
  String get analyticsPrevious;

  /// No description provided for @analyticsNoPrevious.
  ///
  /// In en, this message translates to:
  /// **'No previous baseline'**
  String get analyticsNoPrevious;

  /// No description provided for @analyticsUnchanged.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get analyticsUnchanged;

  /// No description provided for @analyticsTrend.
  ///
  /// In en, this message translates to:
  /// **'Daily link clicks'**
  String get analyticsTrend;

  /// No description provided for @analyticsTrendHint.
  ///
  /// In en, this message translates to:
  /// **'Total clicks and unique clickers for each day.'**
  String get analyticsTrendHint;

  /// No description provided for @analyticsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No activity in this period'**
  String get analyticsEmpty;

  /// No description provided for @analyticsEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Visits and link clicks will appear here as people use your profile.'**
  String get analyticsEmptyText;

  /// No description provided for @analyticsTopLinks.
  ///
  /// In en, this message translates to:
  /// **'Top links'**
  String get analyticsTopLinks;

  /// No description provided for @analyticsLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get analyticsLink;

  /// No description provided for @analyticsShare.
  ///
  /// In en, this message translates to:
  /// **'Share of clicks'**
  String get analyticsShare;

  /// No description provided for @analyticsNoLinks.
  ///
  /// In en, this message translates to:
  /// **'No link clicks yet.'**
  String get analyticsNoLinks;

  /// No description provided for @analyticsViews.
  ///
  /// In en, this message translates to:
  /// **'Visitors'**
  String get analyticsViews;

  /// No description provided for @analyticsFunnel.
  ///
  /// In en, this message translates to:
  /// **'From profile to links'**
  String get analyticsFunnel;

  /// No description provided for @analyticsFunnelHint.
  ///
  /// In en, this message translates to:
  /// **'Unique visitors and unique clickers are counted separately for the selected period.'**
  String get analyticsFunnelHint;

  /// No description provided for @analyticsManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get analyticsManual;

  /// No description provided for @analyticsAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get analyticsAutomatic;

  /// No description provided for @analyticsNavigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation methods'**
  String get analyticsNavigation;

  /// No description provided for @analyticsNavigationHint.
  ///
  /// In en, this message translates to:
  /// **'How visitors move from redirect pages to destinations.'**
  String get analyticsNavigationHint;

  /// No description provided for @analyticsSources.
  ///
  /// In en, this message translates to:
  /// **'Traffic sources'**
  String get analyticsSources;

  /// No description provided for @analyticsDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get analyticsDevices;

  /// No description provided for @analyticsPlatforms.
  ///
  /// In en, this message translates to:
  /// **'Platforms'**
  String get analyticsPlatforms;

  /// No description provided for @analyticsBrowsers.
  ///
  /// In en, this message translates to:
  /// **'Browsers'**
  String get analyticsBrowsers;

  /// No description provided for @analyticsCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get analyticsCountries;

  /// No description provided for @analyticsHours.
  ///
  /// In en, this message translates to:
  /// **'Clicks by hour'**
  String get analyticsHours;

  /// No description provided for @analyticsWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Clicks by weekday'**
  String get analyticsWeekdays;

  /// No description provided for @analyticsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get analyticsUnknown;

  /// No description provided for @analyticsMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get analyticsMobile;

  /// No description provided for @analyticsDesktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get analyticsDesktop;

  /// No description provided for @analyticsTablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get analyticsTablet;

  /// No description provided for @analyticsTimezone.
  ///
  /// In en, this message translates to:
  /// **'Report time zone: {timezone}'**
  String analyticsTimezone(String timezone);

  /// No description provided for @analyticsDataNote.
  ///
  /// In en, this message translates to:
  /// **'Only recorded activity is included. Unique metrics use anonymous visitor identifiers.'**
  String get analyticsDataNote;

  /// No description provided for @analyticsRateNote.
  ///
  /// In en, this message translates to:
  /// **'Unique clickers divided by unique profile visitors. This measures link engagement.'**
  String get analyticsRateNote;

  /// No description provided for @analyticsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load analytics. Please try again.'**
  String get analyticsLoadError;

  /// No description provided for @themesFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get themesFree;

  /// No description provided for @themesPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get themesPremium;

  /// No description provided for @themesClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get themesClassic;

  /// No description provided for @appointmentShare.
  ///
  /// In en, this message translates to:
  /// **'Share appointment'**
  String get appointmentShare;

  /// No description provided for @appointmentCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get appointmentCopyLink;

  /// No description provided for @appointmentLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get appointmentLinkCopied;

  /// No description provided for @appointmentCode.
  ///
  /// In en, this message translates to:
  /// **'Appointment code'**
  String get appointmentCode;

  /// No description provided for @appointmentDetails.
  ///
  /// In en, this message translates to:
  /// **'Appointment details'**
  String get appointmentDetails;

  /// No description provided for @appointmentNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get appointmentNotes;

  /// No description provided for @appointmentStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get appointmentStatusLabel;

  /// No description provided for @appointmentOpenCalendar.
  ///
  /// In en, this message translates to:
  /// **'View appointment / add to calendar'**
  String get appointmentOpenCalendar;

  /// No description provided for @appointmentHistory.
  ///
  /// In en, this message translates to:
  /// **'Appointment history'**
  String get appointmentHistory;

  /// No description provided for @appointmentShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not share the appointment. Try copying the link.'**
  String get appointmentShareFailed;

  /// No description provided for @appointmentTimezone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get appointmentTimezone;

  /// No description provided for @calendarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your week, view appointment details and share bookings.'**
  String get calendarSubtitle;

  /// No description provided for @profileDesignIntro.
  ///
  /// In en, this message translates to:
  /// **'Make your profile yours. Manage your details, visibility and account settings.'**
  String get profileDesignIntro;

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Liik Premium'**
  String get premiumTitle;

  /// No description provided for @premiumIntro.
  ///
  /// In en, this message translates to:
  /// **'More room for your growing business. Monthly and annual plans include the same benefits.'**
  String get premiumIntro;

  /// No description provided for @premiumStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Subscription status unavailable. Refresh to try again.'**
  String get premiumStatusUnknown;

  /// No description provided for @premiumCurrentPremium.
  ///
  /// In en, this message translates to:
  /// **'Your plan: Premium'**
  String get premiumCurrentPremium;

  /// No description provided for @premiumCurrentFree.
  ///
  /// In en, this message translates to:
  /// **'Your plan: Free'**
  String get premiumCurrentFree;

  /// No description provided for @premiumAccessUntil.
  ///
  /// In en, this message translates to:
  /// **'Access until {date}'**
  String premiumAccessUntil(String date);

  /// No description provided for @premiumRenewalOff.
  ///
  /// In en, this message translates to:
  /// **'Renewal is off. Access continues until the paid period ends.'**
  String get premiumRenewalOff;

  /// No description provided for @premiumReviewStore.
  ///
  /// In en, this message translates to:
  /// **'Review your subscription and payment status in the store.'**
  String get premiumReviewStore;

  /// No description provided for @premiumAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get premiumAppointments;

  /// No description provided for @premiumCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get premiumCustomers;

  /// No description provided for @premiumAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get premiumAnalytics;

  /// No description provided for @premiumThemes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get premiumThemes;

  /// No description provided for @premiumDailyFive.
  ///
  /// In en, this message translates to:
  /// **'5 per day'**
  String get premiumDailyFive;

  /// No description provided for @premiumUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get premiumUnlimited;

  /// No description provided for @premiumDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get premiumDays;

  /// No description provided for @premiumFreeThemes.
  ///
  /// In en, this message translates to:
  /// **'Free themes'**
  String get premiumFreeThemes;

  /// No description provided for @premiumAllThemes.
  ///
  /// In en, this message translates to:
  /// **'All themes'**
  String get premiumAllThemes;

  /// No description provided for @premiumMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get premiumMonthly;

  /// No description provided for @premiumAnnual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get premiumAnnual;

  /// No description provided for @premiumUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get premiumUnavailable;

  /// No description provided for @premiumStoreNotReady.
  ///
  /// In en, this message translates to:
  /// **'This plan is not available for purchase right now.'**
  String get premiumStoreNotReady;

  /// No description provided for @premiumSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Premium'**
  String get premiumSubscribe;

  /// No description provided for @premiumRenewalTerms.
  ///
  /// In en, this message translates to:
  /// **'Payment is charged to your store account. Your subscription renews automatically at the displayed price for the selected monthly or annual period unless cancelled. Manage or cancel renewal in your store account before the next billing date.'**
  String get premiumRenewalTerms;

  /// No description provided for @premiumRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get premiumRestore;

  /// No description provided for @premiumManage.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get premiumManage;

  /// No description provided for @premiumPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get premiumPrivacy;

  /// No description provided for @premiumTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get premiumTerms;

  /// No description provided for @premiumError.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect. Please try again.'**
  String get premiumError;

  /// No description provided for @premiumPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the store to complete your payment.'**
  String get premiumPending;

  /// No description provided for @premiumVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying your purchase…'**
  String get premiumVerifying;

  /// No description provided for @premiumRestoring.
  ///
  /// In en, this message translates to:
  /// **'Checking previous purchases…'**
  String get premiumRestoring;

  /// No description provided for @premiumCancelled.
  ///
  /// In en, this message translates to:
  /// **'Purchase cancelled. Your plan has not changed.'**
  String get premiumCancelled;

  /// No description provided for @premiumVerified.
  ///
  /// In en, this message translates to:
  /// **'Your purchase was verified. Premium is ready.'**
  String get premiumVerified;

  /// No description provided for @premiumInactive.
  ///
  /// In en, this message translates to:
  /// **'This purchase does not currently provide Premium access.'**
  String get premiumInactive;

  /// No description provided for @premiumVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not verify your purchase yet. Return to the app or use Restore purchases to retry.'**
  String get premiumVerificationFailed;

  /// No description provided for @premiumAccountMismatch.
  ///
  /// In en, this message translates to:
  /// **'This purchase is linked to another Liik account. Sign in to the account used for the purchase.'**
  String get premiumAccountMismatch;

  /// No description provided for @premiumRestoreFinished.
  ///
  /// In en, this message translates to:
  /// **'The store check is complete. Any returned purchases are verified before your plan changes.'**
  String get premiumRestoreFinished;

  /// No description provided for @premiumUpgrade.
  ///
  /// In en, this message translates to:
  /// **'View Premium'**
  String get premiumUpgrade;

  /// No description provided for @premiumLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Your Free limit has been reached. Existing records remain available. Upgrade to add more.'**
  String get premiumLimitReached;

  /// No description provided for @premiumLocked.
  ///
  /// In en, this message translates to:
  /// **'This feature is included in Premium.'**
  String get premiumLocked;

  /// No description provided for @premiumQuota.
  ///
  /// In en, this message translates to:
  /// **'{used} / {limit} {feature}'**
  String premiumQuota(String used, String limit, String feature);

  /// No description provided for @premiumQuotaDate.
  ///
  /// In en, this message translates to:
  /// **'Appointments on {date} ({timezone})'**
  String premiumQuotaDate(String date, String timezone);

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email. We will send a link to choose a new password.'**
  String get forgotPasswordIntro;

  /// No description provided for @forgotPasswordSend.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get forgotPasswordSend;

  /// No description provided for @forgotPasswordSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get forgotPasswordSending;

  /// No description provided for @forgotPasswordSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, a reset link will arrive shortly. Check your spam folder too. Open the link, choose a new password, then return to Liik to sign in.'**
  String get forgotPasswordSent;

  /// No description provided for @forgotPasswordBack.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get forgotPasswordBack;

  /// No description provided for @forgotPasswordThrottled.
  ///
  /// In en, this message translates to:
  /// **'Please wait a minute before trying again.'**
  String get forgotPasswordThrottled;

  /// No description provided for @forgotPasswordError.
  ///
  /// In en, this message translates to:
  /// **'We could not send your request. Check your connection and try again.'**
  String get forgotPasswordError;

  /// No description provided for @contactsInternationalPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'For a new contact, include + and the country calling code, e.g. +1 202 555 0123.'**
  String get contactsInternationalPhoneHint;

  /// No description provided for @customerCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'CSV import / export'**
  String get customerCsvTitle;

  /// No description provided for @customerCsvIntro.
  ///
  /// In en, this message translates to:
  /// **'Export all contacts matching your current search and letter filter, or import a client list.'**
  String get customerCsvIntro;

  /// No description provided for @customerCsvExport.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get customerCsvExport;

  /// No description provided for @customerCsvTemplate.
  ///
  /// In en, this message translates to:
  /// **'Sample CSV'**
  String get customerCsvTemplate;

  /// No description provided for @customerCsvImport.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get customerCsvImport;

  /// No description provided for @customerCsvFileLimit.
  ///
  /// In en, this message translates to:
  /// **'UTF-8 CSV or TXT, up to 2 MB and 5,000 clients. The first row must contain column headers.'**
  String get customerCsvFileLimit;

  /// No description provided for @customerCsvChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get customerCsvChoose;

  /// No description provided for @customerCsvChange.
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get customerCsvChange;

  /// No description provided for @customerCsvPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview and match columns'**
  String get customerCsvPreview;

  /// No description provided for @customerCsvProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing CSV…'**
  String get customerCsvProcessing;

  /// No description provided for @customerCsvMapping.
  ///
  /// In en, this message translates to:
  /// **'Match columns'**
  String get customerCsvMapping;

  /// No description provided for @customerCsvMappingHelp.
  ///
  /// In en, this message translates to:
  /// **'Match each contact field to a CSV column. Fields marked * are required. Country values must be two-letter codes such as US.'**
  String get customerCsvMappingHelp;

  /// No description provided for @customerCsvUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Not mapped'**
  String get customerCsvUnmapped;

  /// No description provided for @customerCsvRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a column for this required field.'**
  String get customerCsvRequired;

  /// No description provided for @customerCsvDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Use each column only once.'**
  String get customerCsvDuplicate;

  /// No description provided for @customerCsvSamples.
  ///
  /// In en, this message translates to:
  /// **'Sample values'**
  String get customerCsvSamples;

  /// No description provided for @customerCsvSafeHint.
  ///
  /// In en, this message translates to:
  /// **'Existing contacts, including archived contacts, stay unchanged. Duplicate names are skipped. A row error cancels the entire import.'**
  String get customerCsvSafeHint;

  /// No description provided for @customerCsvFailed.
  ///
  /// In en, this message translates to:
  /// **'CSV operation failed. Check your connection and try again.'**
  String get customerCsvFailed;

  /// No description provided for @customerCsvCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get customerCsvCountry;

  /// No description provided for @customerCsvImported.
  ///
  /// In en, this message translates to:
  /// **'{created} contacts imported; {skipped} duplicates skipped.'**
  String customerCsvImported(String created, String skipped);

  /// No description provided for @premiumFirstYear.
  ///
  /// In en, this message translates to:
  /// **'First year offer'**
  String get premiumFirstYear;

  /// No description provided for @premiumAnnualRenewal.
  ///
  /// In en, this message translates to:
  /// **'Then {price}/year. Renews automatically unless cancelled.'**
  String premiumAnnualRenewal(String price);

  /// No description provided for @premiumFreeLabel.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get premiumFreeLabel;

  /// No description provided for @premiumPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumPaidLabel;

  /// No description provided for @profilePublicHint.
  ///
  /// In en, this message translates to:
  /// **'These details appear on your public booking page.'**
  String get profilePublicHint;

  /// No description provided for @profilePreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profilePreferencesTitle;

  /// No description provided for @profilePreferencesHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the time zone for bookings and your app language.'**
  String get profilePreferencesHint;

  /// No description provided for @profileUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get profileUnsaved;

  /// No description provided for @profileUpToDate.
  ///
  /// In en, this message translates to:
  /// **'All changes saved'**
  String get profileUpToDate;

  /// No description provided for @profileDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get profileDiscardTitle;

  /// No description provided for @profileDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Refreshing will replace your unsaved profile changes.'**
  String get profileDiscardBody;

  /// No description provided for @profileDiscardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard and refresh'**
  String get profileDiscardAction;

  /// No description provided for @profileUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Your public link updates after you save.'**
  String get profileUsernameHint;

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile. Check your connection and try again.'**
  String get profileLoadError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'id', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'GB':
            return AppLocalizationsEnGb();
          case 'US':
            return AppLocalizationsEnUs();
        }
        break;
      }
    case 'id':
      {
        switch (locale.countryCode) {
          case 'ID':
            return AppLocalizationsIdId();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
