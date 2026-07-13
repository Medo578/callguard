import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'CallGuard'**
  String get appName;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'1.0.0'**
  String get appVersion;

  /// No description provided for @splash_title.
  ///
  /// In en, this message translates to:
  /// **'Integrated Digital Security'**
  String get splash_title;

  /// No description provided for @splash_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Protect your identity from spam and fraud calls'**
  String get splash_subtitle;

  /// No description provided for @splash_loading.
  ///
  /// In en, this message translates to:
  /// **'Initializing system...'**
  String get splash_loading;

  /// No description provided for @onboarding_smart_protection_title.
  ///
  /// In en, this message translates to:
  /// **'Smart Protection'**
  String get onboarding_smart_protection_title;

  /// No description provided for @onboarding_smart_protection_desc.
  ///
  /// In en, this message translates to:
  /// **'AI-powered protection against spam and fraud calls'**
  String get onboarding_smart_protection_desc;

  /// No description provided for @onboarding_real_time_title.
  ///
  /// In en, this message translates to:
  /// **'Real-Time Alerts'**
  String get onboarding_real_time_title;

  /// No description provided for @onboarding_real_time_desc.
  ///
  /// In en, this message translates to:
  /// **'Get instant alerts for suspicious numbers'**
  String get onboarding_real_time_desc;

  /// No description provided for @onboarding_community_title.
  ///
  /// In en, this message translates to:
  /// **'Community Powered'**
  String get onboarding_community_title;

  /// No description provided for @onboarding_community_desc.
  ///
  /// In en, this message translates to:
  /// **'Join millions in fighting phone scams together'**
  String get onboarding_community_desc;

  /// No description provided for @onboarding_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboarding_skip;

  /// No description provided for @onboarding_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboarding_next;

  /// No description provided for @onboarding_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboarding_start;

  /// No description provided for @auth_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get auth_sign_in;

  /// No description provided for @auth_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get auth_login;

  /// No description provided for @auth_continue_as_guest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get auth_continue_as_guest;

  /// No description provided for @auth_privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get auth_privacy_policy;

  /// No description provided for @auth_terms_of_service.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get auth_terms_of_service;

  /// No description provided for @auth_verify_phone.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Phone'**
  String get auth_verify_phone;

  /// No description provided for @auth_verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get auth_verify;

  /// No description provided for @auth_resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get auth_resend_code;

  /// No description provided for @auth_phone_number_hint.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get auth_phone_number_hint;

  /// No description provided for @auth_enter_phone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get auth_enter_phone;

  /// No description provided for @auth_enter_otp.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code'**
  String get auth_enter_otp;

  /// No description provided for @auth_send_code.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get auth_send_code;

  /// No description provided for @auth_or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get auth_or;

  /// No description provided for @auth_sign_in_with_google.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get auth_sign_in_with_google;

  /// No description provided for @auth_sign_in_anonymously.
  ///
  /// In en, this message translates to:
  /// **'Continue without signing in'**
  String get auth_sign_in_anonymously;

  /// No description provided for @nav_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// No description provided for @nav_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get nav_history;

  /// No description provided for @nav_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get nav_search;

  /// No description provided for @nav_contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get nav_contacts;

  /// No description provided for @nav_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get nav_profile;

  /// No description provided for @search_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome,'**
  String get search_title;

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search phone number...'**
  String get search_hint;

  /// No description provided for @search_button.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search_button;

  /// No description provided for @search_not_found_title.
  ///
  /// In en, this message translates to:
  /// **'Number not found'**
  String get search_not_found_title;

  /// No description provided for @search_not_found_desc.
  ///
  /// In en, this message translates to:
  /// **'This number is not in our database yet'**
  String get search_not_found_desc;

  /// No description provided for @search_report.
  ///
  /// In en, this message translates to:
  /// **'Report this number'**
  String get search_report;

  /// No description provided for @search_error.
  ///
  /// In en, this message translates to:
  /// **'Search error'**
  String get search_error;

  /// No description provided for @search_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get search_retry;

  /// No description provided for @search_rate_limited.
  ///
  /// In en, this message translates to:
  /// **'Rate limit exceeded'**
  String get search_rate_limited;

  /// No description provided for @search_rate_limited_desc.
  ///
  /// In en, this message translates to:
  /// **'You have exceeded the search limit. Please wait before trying again.'**
  String get search_rate_limited_desc;

  /// No description provided for @search_history_title.
  ///
  /// In en, this message translates to:
  /// **'Search History'**
  String get search_history_title;

  /// No description provided for @search_clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get search_clear_all;

  /// No description provided for @search_categories_title.
  ///
  /// In en, this message translates to:
  /// **'Popular Categories'**
  String get search_categories_title;

  /// No description provided for @search_banking.
  ///
  /// In en, this message translates to:
  /// **'Banking & Finance'**
  String get search_banking;

  /// No description provided for @search_shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping Companies'**
  String get search_shipping;

  /// No description provided for @search_potential_fraud.
  ///
  /// In en, this message translates to:
  /// **'Potential Fraud'**
  String get search_potential_fraud;

  /// No description provided for @search_safe_number.
  ///
  /// In en, this message translates to:
  /// **'Safe Number'**
  String get search_safe_number;

  /// No description provided for @search_fraud_number.
  ///
  /// In en, this message translates to:
  /// **'Fraud Number'**
  String get search_fraud_number;

  /// No description provided for @search_suspicious.
  ///
  /// In en, this message translates to:
  /// **'Suspicious'**
  String get search_suspicious;

  /// No description provided for @result_fraud.
  ///
  /// In en, this message translates to:
  /// **'Fraud'**
  String get result_fraud;

  /// No description provided for @result_suspicious.
  ///
  /// In en, this message translates to:
  /// **'Suspicious'**
  String get result_suspicious;

  /// No description provided for @result_safe.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get result_safe;

  /// No description provided for @result_spam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get result_spam;

  /// No description provided for @result_confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get result_confidence;

  /// No description provided for @result_reports.
  ///
  /// In en, this message translates to:
  /// **'reports'**
  String get result_reports;

  /// No description provided for @caller_details_title.
  ///
  /// In en, this message translates to:
  /// **'Caller Details'**
  String get caller_details_title;

  /// No description provided for @caller_loading.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get caller_loading;

  /// No description provided for @caller_call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get caller_call;

  /// No description provided for @caller_message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get caller_message;

  /// No description provided for @caller_block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get caller_block;

  /// No description provided for @caller_report.
  ///
  /// In en, this message translates to:
  /// **'Report this number'**
  String get caller_report;

  /// No description provided for @caller_blocked.
  ///
  /// In en, this message translates to:
  /// **'Number blocked'**
  String get caller_blocked;

  /// No description provided for @caller_error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get caller_error;

  /// No description provided for @caller_block_number.
  ///
  /// In en, this message translates to:
  /// **'Block Number'**
  String get caller_block_number;

  /// No description provided for @caller_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get caller_cancel;

  /// No description provided for @caller_spam_confidence.
  ///
  /// In en, this message translates to:
  /// **'Spam Confidence'**
  String get caller_spam_confidence;

  /// No description provided for @caller_trust_level.
  ///
  /// In en, this message translates to:
  /// **'Trust Level'**
  String get caller_trust_level;

  /// No description provided for @caller_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get caller_retry;

  /// No description provided for @caller_verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get caller_verified;

  /// No description provided for @caller_unverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get caller_unverified;

  /// No description provided for @history_title.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history_title;

  /// No description provided for @history_clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get history_clear_all;

  /// No description provided for @history_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get history_empty_title;

  /// No description provided for @history_empty_desc.
  ///
  /// In en, this message translates to:
  /// **'Sign in and search numbers to see your history here'**
  String get history_empty_desc;

  /// No description provided for @history_fraud.
  ///
  /// In en, this message translates to:
  /// **'Fraud Number'**
  String get history_fraud;

  /// No description provided for @history_safe.
  ///
  /// In en, this message translates to:
  /// **'Safe Number'**
  String get history_safe;

  /// No description provided for @history_suspicious.
  ///
  /// In en, this message translates to:
  /// **'Suspicious'**
  String get history_suspicious;

  /// No description provided for @history_shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping Company'**
  String get history_shipping;

  /// No description provided for @history_spam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get history_spam;

  /// No description provided for @contacts_title.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts_title;

  /// No description provided for @contacts_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search contacts...'**
  String get contacts_search_hint;

  /// No description provided for @contacts_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading contacts...'**
  String get contacts_loading;

  /// No description provided for @contacts_syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get contacts_syncing;

  /// No description provided for @contacts_advanced_protection.
  ///
  /// In en, this message translates to:
  /// **'Advanced Protection'**
  String get contacts_advanced_protection;

  /// No description provided for @contacts_enable_sync.
  ///
  /// In en, this message translates to:
  /// **'Enable Sync'**
  String get contacts_enable_sync;

  /// No description provided for @contacts_no_results.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get contacts_no_results;

  /// No description provided for @contacts_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get contacts_retry;

  /// No description provided for @contacts_sync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get contacts_sync;

  /// No description provided for @contacts_permission_title.
  ///
  /// In en, this message translates to:
  /// **'Contacts Access'**
  String get contacts_permission_title;

  /// No description provided for @contacts_permission_desc.
  ///
  /// In en, this message translates to:
  /// **'Allow access to sync your contacts for caller identification'**
  String get contacts_permission_desc;

  /// No description provided for @profile_title.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile_title;

  /// No description provided for @profile_admin_panel.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get profile_admin_panel;

  /// No description provided for @profile_dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get profile_dark_mode;

  /// No description provided for @profile_logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get profile_logout;

  /// No description provided for @profile_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load profile'**
  String get profile_load_failed;

  /// No description provided for @profile_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get profile_retry;

  /// No description provided for @profile_member_since.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get profile_member_since;

  /// No description provided for @profile_total_searches.
  ///
  /// In en, this message translates to:
  /// **'Total Searches'**
  String get profile_total_searches;

  /// No description provided for @profile_total_reports.
  ///
  /// In en, this message translates to:
  /// **'Total Reports'**
  String get profile_total_reports;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @settings_general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settings_general;

  /// No description provided for @settings_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_language;

  /// No description provided for @settings_arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get settings_arabic;

  /// No description provided for @settings_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settings_english;

  /// No description provided for @settings_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settings_notifications;

  /// No description provided for @settings_auto_sync.
  ///
  /// In en, this message translates to:
  /// **'Auto Sync'**
  String get settings_auto_sync;

  /// No description provided for @settings_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settings_about;

  /// No description provided for @settings_version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settings_version;

  /// No description provided for @settings_licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get settings_licenses;

  /// No description provided for @settings_privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settings_privacy_policy;

  /// No description provided for @settings_choose_language.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get settings_choose_language;

  /// No description provided for @settings_select_language.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language'**
  String get settings_select_language;

  /// No description provided for @settings_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settings_cancel;

  /// No description provided for @home_shield_active.
  ///
  /// In en, this message translates to:
  /// **'Shield Active'**
  String get home_shield_active;

  /// No description provided for @home_shield_desc.
  ///
  /// In en, this message translates to:
  /// **'You are protected from fraud and spam.'**
  String get home_shield_desc;

  /// No description provided for @home_active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get home_active;

  /// No description provided for @home_quick_actions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get home_quick_actions;

  /// No description provided for @home_report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get home_report;

  /// No description provided for @home_guide.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get home_guide;

  /// No description provided for @home_block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get home_block;

  /// No description provided for @report_title.
  ///
  /// In en, this message translates to:
  /// **'Report Number'**
  String get report_title;

  /// No description provided for @report_number.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get report_number;

  /// No description provided for @report_category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get report_category;

  /// No description provided for @report_submit.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get report_submit;

  /// No description provided for @report_submitted.
  ///
  /// In en, this message translates to:
  /// **'Report Submitted'**
  String get report_submitted;

  /// No description provided for @report_community_help.
  ///
  /// In en, this message translates to:
  /// **'Help the community by reporting unwanted calls.'**
  String get report_community_help;

  /// No description provided for @report_category_hint.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get report_category_hint;

  /// No description provided for @report_description_label.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get report_description_label;

  /// No description provided for @report_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Provide additional details...'**
  String get report_description_hint;

  /// No description provided for @report_daily_limit.
  ///
  /// In en, this message translates to:
  /// **'You can submit up to 50 reports per day. Each number can only be reported once by you.'**
  String get report_daily_limit;

  /// No description provided for @report_enter_number.
  ///
  /// In en, this message translates to:
  /// **'Please enter a phone number'**
  String get report_enter_number;

  /// No description provided for @report_valid_number.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get report_valid_number;

  /// No description provided for @report_success.
  ///
  /// In en, this message translates to:
  /// **'Report submitted successfully'**
  String get report_success;

  /// No description provided for @report_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit report'**
  String get report_error;

  /// No description provided for @report_category_spam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get report_category_spam;

  /// No description provided for @report_category_scam.
  ///
  /// In en, this message translates to:
  /// **'Scam'**
  String get report_category_scam;

  /// No description provided for @report_category_telemarketing.
  ///
  /// In en, this message translates to:
  /// **'Telemarketing'**
  String get report_category_telemarketing;

  /// No description provided for @report_category_fraud.
  ///
  /// In en, this message translates to:
  /// **'Fraud'**
  String get report_category_fraud;

  /// No description provided for @report_category_business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get report_category_business;

  /// No description provided for @report_category_personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get report_category_personal;

  /// No description provided for @spam_list_title.
  ///
  /// In en, this message translates to:
  /// **'Spam Numbers'**
  String get spam_list_title;

  /// No description provided for @spam_list_search.
  ///
  /// In en, this message translates to:
  /// **'Search numbers or names...'**
  String get spam_list_search;

  /// No description provided for @spam_list_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading spam numbers...'**
  String get spam_list_loading;

  /// No description provided for @spam_list_empty.
  ///
  /// In en, this message translates to:
  /// **'No spam numbers reported yet'**
  String get spam_list_empty;

  /// No description provided for @spam_list_no_results.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get spam_list_no_results;

  /// No description provided for @admin_title.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get admin_title;

  /// No description provided for @admin_stats.
  ///
  /// In en, this message translates to:
  /// **'System Statistics'**
  String get admin_stats;

  /// No description provided for @admin_total_users.
  ///
  /// In en, this message translates to:
  /// **'Total Users'**
  String get admin_total_users;

  /// No description provided for @admin_fraud_numbers.
  ///
  /// In en, this message translates to:
  /// **'Fraud Numbers'**
  String get admin_fraud_numbers;

  /// No description provided for @admin_total_reports.
  ///
  /// In en, this message translates to:
  /// **'Total Reports'**
  String get admin_total_reports;

  /// No description provided for @admin_blocked_numbers.
  ///
  /// In en, this message translates to:
  /// **'Blocked Numbers'**
  String get admin_blocked_numbers;

  /// No description provided for @admin_active_today.
  ///
  /// In en, this message translates to:
  /// **'Active Today'**
  String get admin_active_today;

  /// No description provided for @admin_manage_users.
  ///
  /// In en, this message translates to:
  /// **'Manage Users'**
  String get admin_manage_users;

  /// No description provided for @admin_search_uid.
  ///
  /// In en, this message translates to:
  /// **'Search by User UID'**
  String get admin_search_uid;

  /// No description provided for @admin_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get admin_search;

  /// No description provided for @admin_user_not_found.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get admin_user_not_found;

  /// No description provided for @admin_ban_user.
  ///
  /// In en, this message translates to:
  /// **'Ban User'**
  String get admin_ban_user;

  /// No description provided for @admin_unban_user.
  ///
  /// In en, this message translates to:
  /// **'Unban User'**
  String get admin_unban_user;

  /// No description provided for @admin_verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get admin_verified;

  /// No description provided for @admin_not_verified.
  ///
  /// In en, this message translates to:
  /// **'Not Verified'**
  String get admin_not_verified;

  /// No description provided for @admin_reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get admin_reports;

  /// No description provided for @admin_searches.
  ///
  /// In en, this message translates to:
  /// **'Searches'**
  String get admin_searches;

  /// No description provided for @admin_member_since.
  ///
  /// In en, this message translates to:
  /// **'Member Since'**
  String get admin_member_since;

  /// No description provided for @admin_ban_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to ban {user}?'**
  String admin_ban_confirm(Object user);

  /// No description provided for @admin_ban_success.
  ///
  /// In en, this message translates to:
  /// **'User banned successfully'**
  String get admin_ban_success;

  /// No description provided for @admin_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get admin_status;

  /// No description provided for @admin_no_reports.
  ///
  /// In en, this message translates to:
  /// **'No reports found'**
  String get admin_no_reports;

  /// No description provided for @admin_verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get admin_verify;

  /// No description provided for @admin_block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get admin_block;

  /// No description provided for @admin_unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get admin_unblock;

  /// No description provided for @admin_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get admin_delete;

  /// No description provided for @admin_phone_numbers.
  ///
  /// In en, this message translates to:
  /// **'Phone Numbers'**
  String get admin_phone_numbers;

  /// No description provided for @admin_search_phone.
  ///
  /// In en, this message translates to:
  /// **'Search by phone number'**
  String get admin_search_phone;

  /// No description provided for @admin_no_numbers.
  ///
  /// In en, this message translates to:
  /// **'No numbers found'**
  String get admin_no_numbers;

  /// No description provided for @admin_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get admin_retry;

  /// No description provided for @admin_dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get admin_dashboard;

  /// No description provided for @admin_users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get admin_users;

  /// No description provided for @admin_numbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get admin_numbers;

  /// No description provided for @admin_back_to_app.
  ///
  /// In en, this message translates to:
  /// **'Back to App'**
  String get admin_back_to_app;

  /// No description provided for @admin_logs.
  ///
  /// In en, this message translates to:
  /// **'Activity Logs'**
  String get admin_logs;

  /// No description provided for @admin_number_verified.
  ///
  /// In en, this message translates to:
  /// **'Number verified'**
  String get admin_number_verified;

  /// No description provided for @admin_number_blocked.
  ///
  /// In en, this message translates to:
  /// **'Number blocked'**
  String get admin_number_blocked;

  /// No description provided for @admin_number_unblocked.
  ///
  /// In en, this message translates to:
  /// **'Number unblocked'**
  String get admin_number_unblocked;

  /// No description provided for @admin_report_deleted.
  ///
  /// In en, this message translates to:
  /// **'Report deleted'**
  String get admin_report_deleted;

  /// No description provided for @admin_filter_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get admin_filter_all;

  /// No description provided for @admin_filter_spam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get admin_filter_spam;

  /// No description provided for @admin_filter_scam.
  ///
  /// In en, this message translates to:
  /// **'Scam'**
  String get admin_filter_scam;

  /// No description provided for @admin_filter_telemarketer.
  ///
  /// In en, this message translates to:
  /// **'Telemarketer'**
  String get admin_filter_telemarketer;

  /// No description provided for @admin_filter_harassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get admin_filter_harassment;

  /// No description provided for @admin_filter_robocall.
  ///
  /// In en, this message translates to:
  /// **'Robocall'**
  String get admin_filter_robocall;

  /// No description provided for @admin_filter_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get admin_filter_other;

  /// No description provided for @admin_filter_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get admin_filter_pending;

  /// No description provided for @admin_filter_reviewed.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get admin_filter_reviewed;

  /// No description provided for @admin_filter_resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get admin_filter_resolved;

  /// No description provided for @error_try_again.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get error_try_again;

  /// No description provided for @error_network.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection.'**
  String get error_network;

  /// No description provided for @error_server.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later.'**
  String get error_server;

  /// No description provided for @error_unknown.
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred.'**
  String get error_unknown;

  /// No description provided for @error_no_internet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get error_no_internet;

  /// No description provided for @general_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get general_ok;

  /// No description provided for @general_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get general_yes;

  /// No description provided for @general_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get general_no;

  /// No description provided for @general_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get general_confirm;

  /// No description provided for @general_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get general_save;

  /// No description provided for @reputation_spam_score.
  ///
  /// In en, this message translates to:
  /// **'Spam Score'**
  String get reputation_spam_score;

  /// No description provided for @reputation_confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get reputation_confidence;

  /// No description provided for @reputation_trusted.
  ///
  /// In en, this message translates to:
  /// **'Trusted'**
  String get reputation_trusted;

  /// No description provided for @reputation_basic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get reputation_basic;

  /// No description provided for @reputation_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get reputation_unknown;

  /// No description provided for @incoming_call_title.
  ///
  /// In en, this message translates to:
  /// **'Incoming Call...'**
  String get incoming_call_title;

  /// No description provided for @incoming_call_warning.
  ///
  /// In en, this message translates to:
  /// **'Fraud Warning!'**
  String get incoming_call_warning;

  /// No description provided for @incoming_call_reported.
  ///
  /// In en, this message translates to:
  /// **'Reported by {count} users'**
  String incoming_call_reported(Object count);

  /// No description provided for @permission_contacts_title.
  ///
  /// In en, this message translates to:
  /// **'Access Your Contacts'**
  String get permission_contacts_title;

  /// No description provided for @permission_contacts_encrypted.
  ///
  /// In en, this message translates to:
  /// **'Your contacts are encrypted and never shared with third parties'**
  String get permission_contacts_encrypted;

  /// No description provided for @permission_contacts_sync.
  ///
  /// In en, this message translates to:
  /// **'Sync contacts to identify unknown callers from your network'**
  String get permission_contacts_sync;

  /// No description provided for @permission_contacts_privacy.
  ///
  /// In en, this message translates to:
  /// **'We only read names and phone numbers, never other data'**
  String get permission_contacts_privacy;

  /// No description provided for @permission_contacts_disable.
  ///
  /// In en, this message translates to:
  /// **'You can disable sync anytime in Settings'**
  String get permission_contacts_disable;

  /// No description provided for @permission_learn_more.
  ///
  /// In en, this message translates to:
  /// **'Learn More'**
  String get permission_learn_more;

  /// No description provided for @permission_grant.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get permission_grant;

  /// No description provided for @time_just_now.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get time_just_now;

  /// No description provided for @time_minutes_ago.
  ///
  /// In en, this message translates to:
  /// **'m ago'**
  String get time_minutes_ago;

  /// No description provided for @time_hours_ago.
  ///
  /// In en, this message translates to:
  /// **'h ago'**
  String get time_hours_ago;

  /// No description provided for @time_days_ago.
  ///
  /// In en, this message translates to:
  /// **'d ago'**
  String get time_days_ago;

  /// No description provided for @time_months_ago.
  ///
  /// In en, this message translates to:
  /// **'mo ago'**
  String get time_months_ago;

  /// No description provided for @time_years_ago.
  ///
  /// In en, this message translates to:
  /// **'y ago'**
  String get time_years_ago;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
