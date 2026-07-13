import 'package:callguard/features/search/data/models/search_result_model.dart';
import 'package:callguard/features/search/data/models/spam_info_model.dart';
import 'package:callguard/features/caller/data/models/caller_info_model.dart';

class DemoData {
  static const _now = '2026-07-13T12:00:00.000Z';

  static final List<_DemoEntry> _entries = [
    _DemoEntry(
      phone: '+966551234567',
      name: 'محمد الأحمد',
      business: 'البنك الأهلي السعودي',
      businessCat: 'بنوك ومالية',
      isVerified: true,
      spamScore: 12,
      confidenceScore: 95,
      reports: 3,
    ),
    _DemoEntry(
      phone: '+966501112233',
      name: 'شركة الاتصالات',
      business: 'STC',
      businessCat: 'اتصالات',
      isVerified: true,
      spamScore: 5,
      confidenceScore: 98,
      reports: 1,
    ),
    _DemoEntry(
      phone: '+966591234567',
      name: 'مصطفى كامل',
      spamScore: 87,
      confidenceScore: 92,
      reports: 142,
      category: 'نصب واحتيال',
    ),
    _DemoEntry(
      phone: '+966551112233',
      name: 'نورا عبدالله',
      spamScore: 6,
      confidenceScore: 88,
      reports: 2,
    ),
    _DemoEntry(
      phone: '+966581234567',
      name: 'شركة الإعلانات المبوبة',
      business: 'حراج',
      businessCat: 'خدمات',
      spamScore: 45,
      confidenceScore: 72,
      reports: 38,
      category: 'تسويق',
    ),
    _DemoEntry(
      phone: '+966502223344',
      name: 'مجهول',
      spamScore: 72,
      confidenceScore: 85,
      reports: 89,
      category: 'مكالمات مزعجة',
    ),
    _DemoEntry(
      phone: '+966512345678',
      name: 'فهد الحربي',
      spamScore: 3,
      confidenceScore: 90,
      reports: 0,
    ),
    _DemoEntry(
      phone: '+966551234567',
      spamScore: 94,
      confidenceScore: 97,
      reports: 231,
      category: 'احتيال بنكي',
    ),
    _DemoEntry(
      phone: '+966552223344',
      name: 'صيدلية النهدي',
      business: 'النهدي',
      businessCat: 'صيدلية',
      isVerified: true,
      spamScore: 2,
      confidenceScore: 99,
      reports: 0,
    ),
    _DemoEntry(
      phone: '+966502345678',
      name: 'سامي العتيبي',
      spamScore: 55,
      confidenceScore: 68,
      reports: 24,
      category: 'مبيعات',
    ),
    _DemoEntry(
      phone: '+966591112233',
      name: 'أميرة محمد',
      spamScore: 8,
      confidenceScore: 85,
      reports: 5,
    ),
    _DemoEntry(
      phone: '+966558877665',
      name: 'محلات التوفير',
      business: 'التوفير',
      businessCat: 'تسوق',
      spamScore: 35,
      confidenceScore: 62,
      reports: 17,
      category: 'إعلانات',
    ),
    _DemoEntry(
      phone: '+966123456789',
      name: 'أحمد محمود',
      spamScore: 95,
      confidenceScore: 98,
      reports: 312,
      category: 'احتيال',
    ),
    _DemoEntry(
      phone: '+966507654321',
      name: 'ليلى سالم',
      spamScore: 15,
      confidenceScore: 78,
      reports: 8,
    ),
    _DemoEntry(
      phone: '+966554433221',
      name: 'بنك الراجحي',
      business: 'بنك الراجحي',
      businessCat: 'بنوك ومالية',
      isVerified: true,
      spamScore: 1,
      confidenceScore: 99,
      reports: 0,
    ),
  ];

  static List<_DemoEntry> get entries => _entries;

  static _DemoEntry? _findByPhone(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'\s+'), '');
    for (final entry in _entries) {
      if (entry.phone.replaceAll(RegExp(r'\s+'), '') == cleaned) {
        return entry;
      }
    }
    return null;
  }

  static SearchResultModel? searchResultFor(String phoneNumber) {
    final entry = _findByPhone(phoneNumber);
    if (entry == null) return null;

    return SearchResultModel(
      phoneNumber: entry.phone,
      displayName: entry.name,
      businessName: entry.business,
      businessCategory: entry.businessCat,
      isVerified: entry.isVerified,
      lastUpdated: _parseTime(_now),
      spamInfo: SpamInfoModel(
        isSpam: entry.spamScore >= 61,
        spamScore: entry.spamScore,
        reportCount: entry.reports,
        spamCategory: entry.category,
        confidenceScore: entry.confidenceScore,
      ),
    );
  }

  static CallerInfoModel? callerInfoFor(String phoneNumber) {
    final entry = _findByPhone(phoneNumber);
    if (entry == null) return null;

    return CallerInfoModel(
      phoneNumber: entry.phone,
      displayName: entry.name,
      businessName: entry.business,
      businessCategory: entry.businessCat,
      isSpam: entry.spamScore >= 61,
      spamScore: entry.spamScore,
      confidenceScore: entry.confidenceScore,
      isVerified: entry.isVerified,
      reportsCount: entry.reports,
      lastUpdated: _parseTime(_now),
    );
  }

  static List<String> get samplePhoneNumbers =>
      _entries.map((e) => e.phone).toList();

  static List<String> get sampleSearchHistory =>
      _entries.take(5).map((e) => e.phone).toList();

  static DateTime _parseTime(String iso) => DateTime.parse(iso);
}

class _DemoEntry {
  final String phone;
  final String? name;
  final String? business;
  final String? businessCat;
  final bool isVerified;
  final int spamScore;
  final int confidenceScore;
  final int reports;
  final String? category;

  const _DemoEntry({
    required this.phone,
    this.name,
    this.business,
    this.businessCat,
    this.isVerified = false,
    required this.spamScore,
    required this.confidenceScore,
    required this.reports,
    this.category,
  });
}
