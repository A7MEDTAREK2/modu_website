class AppConstants {
  static const String brandName = 'MODU';
  static const String productDesktop = 'ModuPOS';
  static const String productMobile = 'ModuX';
  static const String slogan = 'One Business. One System';

  static const String founderNameAr = 'م. أحمد طارق';
  static const String founderNameEn = 'Eng. Ahmed Tarek';

  static const String appTitle = 'MODU — ModuPOS & ModuX | One Business. One System';

  static const String email = 'modytareq225@gmail.com';
  static const String phone = '+201092400184';
  static const String cleanPhone = '201092400184';
  static const String whatsapp = 'https://wa.me/201092400184';
  static const String facebook = 'https://www.facebook.com/1573465775847450';

  static const double maxWidth = 1220;
  static const double sectionPadding = 84.0;
  static const double cardBorderRadius = 20.0;
  static const double buttonHeight = 52.0;

  static String whatsappTrialUrl({required bool isAr, String? customText}) {
    final defaultMsg = isAr
        ? 'السلام عليكم، مهتم بتجربة نظام ModuPOS وتطبيق ModuX من شركة MODU لمشروعي.'
        : 'Hello MODU team, I would like to book a free demo of ModuPOS & ModuX for my business.';
    final encoded = Uri.encodeComponent(customText ?? defaultMsg);
    return 'https://wa.me/$cleanPhone?text=$encoded';
  }
}
