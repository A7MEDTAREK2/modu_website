import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  bool _previewDark = true;

  void _openLightbox(BuildContext context, String imagePath, String title) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.85),
      builder: (ctx) => Dialog(
        backgroundColor: ColorConstants.secondaryNavy,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: ColorConstants.border),
        ),
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980, maxHeight: 720),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: AppTextStyles.font(
                          context,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: ColorConstants.textWhite),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      color: const Color(0xFF0B1220),
                      child: Image.asset(imagePath, fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final pillars = [
      {
        'badge': isAr ? 'تطبيق سطح المكتب (Windows)' : 'Windows Desktop POS',
        'title': 'ModuPOS',
        'subtitle': isAr
            ? 'كاشير سريع + مخزون + تقارير + أوفلاين 100%'
            : 'Fast POS • Inventory • Reports • 100% Offline',
        'description': isAr
            ? 'قاعدة بيانات SQLite محلية تخلي الكاشير يبيع ويطبع فواتير وباركود وتذاكر مطبخ حتى لو الإنترنت مقطوع، مع تقسيم السداد، إدارة المشتريات والموردين، وصلاحيات دقيقة لكل موظف.'
            : 'Powered by local SQLite so cashiers keep selling and printing receipts, kitchen tickets, and barcodes even offline — complete with split payments, purchasing, suppliers, and granular staff permissions.',
        'tags': isAr
            ? ['SQLite أوفلاين', 'باركود وطباعة', 'Dark & Light', 'تصدير PDF & Excel']
            : ['SQLite Offline', 'Barcode & Print', 'Dark & Light', 'PDF & Excel'],
        'image': 'assets/images/modu_pos_cashier.png',
        'isPhone': false,
        'accent': ColorConstants.lightBlue,
      },
      {
        'badge': isAr ? 'تطبيق صاحب النشاط (Mobile)' : 'Owner Mobile App',
        'title': 'ModuX',
        'subtitle': isAr
            ? 'إدارة الفروع والمخزون والمشتريات من تليفونك'
            : 'Control Branches, Stock & Purchasing on Mobile',
        'description': isAr
            ? 'مش مجرد تطبيق تقارير — من ModuX تتابع صافي المبيعات والأرباح والورديات لكل فرع، وتنفذ تحويلات مخزون بين الفروع، وتنشئ فواتير مشتريات وتسدّد مستحقات الموردين من أي مكان.'
            : 'More than dashboards — track live branch sales, shifts, and low stock, then execute inter-branch stock transfers, record purchase invoices, and settle supplier balances right from your phone.',
        'tags': isAr
            ? ['متابعة الفروع', 'تحويل مخزون', 'مشتريات وموردين', 'تقارير فورية']
            : ['Multi-Branch', 'Stock Transfers', 'Purchases & Suppliers', 'Live Reports'],
        'image': 'assets/images/modu_mobile_app.webp',
        'isPhone': true,
        'accent': ColorConstants.emerald,
      },
      {
        'badge': isAr ? 'الشبكة الداخلية والطباعة' : 'Local Network & Printing',
        'title': 'ModuPOS Hub',
        'subtitle': isAr
            ? 'ربط عدة كاشيرات داخل الفرع + طابور طباعة ذكي'
            : 'Multi-Register LAN Sync + Smart Print Queue',
        'description': isAr
            ? 'لو عندك أكتر من كاشير في نفس الفرع، خادم ModuPOS Hub يبادل التحديثات عبر الشبكة المحلية LAN بدون إنترنت، مع خدمة ModuPrintService للطباعة على طابعات الكاشير والمطبخ والباركود وجسر اختياري للسحابة.'
            : 'Connect multiple cashiers inside the same branch over your local LAN even without external internet, paired with ModuPrintService for queued receipt, kitchen, and barcode printing plus an optional cloud bridge.',
        'tags': isAr
            ? ['شبكة محلية LAN', 'تعدد الكاشيرات', 'طابور طباعة', 'جسر سحابي']
            : ['Local LAN Hub', 'Multi-POS', 'Print Queue', 'Cloud Bridge'],
        'image': 'assets/images/modu_analytics.png',
        'isPhone': false,
        'accent': ColorConstants.primary,
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 28,
        vertical: 84,
      ),
      color: ColorConstants.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              SectionHeader(
                title: isAr ? 'منظومة MODU المتكاملة' : 'THE MODU ECOSYSTEM',
                subtitle: isAr
                    ? 'ثلاث ركائز تعمل معاً في نظام واحد'
                    : 'Three Pillars Built to Work as One',
                description: isAr
                    ? 'سواء عندك فرع واحد أو عدة فروع، منظومة MODU تربط الكاشير والشبكة الداخلية وتطبيق الموبايل بسلاسة تامة.'
                    : 'Whether you run a single counter or multiple branches, MODU connects desktop POS, local LAN sync, and mobile owner control seamlessly.',
              ),
              const SizedBox(height: 48),

              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1040 ? 3 : (w >= 680 ? 2 : 1);
                  const spacing = 24.0;
                  final cardW = (w - (spacing * (cols - 1))) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: pillars.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final item = entry.value;
                      return SizedBox(
                        width: cardW,
                        child: _buildPillarCard(context, item)
                            .animate()
                            .fadeIn(duration: 450.ms, delay: (idx * 120).ms)
                            .slideY(begin: 0.14, end: 0),
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 44),
              _buildDarkLightInteractiveCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPillarCard(BuildContext context, Map<String, dynamic> item) {
    final isAr = LocaleScope.isAr(context);
    final accent = item['accent'] as Color;
    final isPhone = item['isPhone'] as bool;
    final img = item['image'] as String;
    final title = item['title'] as String;

    return GlassCard(
      padding: EdgeInsets.zero,
      borderColor: accent,
      onTap: () => _openLightbox(context, img, '$title — ${item['subtitle']}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
            child: Container(
              height: 215,
              width: double.infinity,
              color: const Color(0xFF0A1222),
              padding: const EdgeInsets.all(10),
              child: Stack(
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(isPhone ? 16 : 10),
                      child: Image.asset(
                        img,
                        fit: BoxFit.contain,
                        height: 195,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: isAr ? 6 : null,
                    left: isAr ? null : 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: ColorConstants.darkNavy.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: accent.withOpacity(0.6)),
                      ),
                      child: Text(
                        item['badge'] as String,
                        style: AppTextStyles.font(
                          context,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.latin(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: ColorConstants.textWhite,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['subtitle'] as String,
                  style: AppTextStyles.font(
                    context,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item['description'] as String,
                  style: AppTextStyles.font(
                    context,
                    fontSize: 14,
                    color: ColorConstants.textSecondary,
                    height: 1.65,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: (item['tags'] as List<String>).map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.11),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: accent.withOpacity(0.32)),
                      ),
                      child: Text(
                        tag,
                        style: AppTextStyles.font(
                          context,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.textWhite,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDarkLightInteractiveCard(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isDesktop = MediaQuery.of(context).size.width >= 920;

    return GlassCard(
      borderColor: ColorConstants.lightBlue,
      padding: EdgeInsets.all(isDesktop ? 32 : 20),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: _buildThemeCopy(context, isAr)),
                const SizedBox(width: 32),
                Expanded(flex: 7, child: _buildThemePreviewImage(context, isAr)),
              ],
            )
          : Column(
              children: [
                _buildThemeCopy(context, isAr),
                const SizedBox(height: 24),
                _buildThemePreviewImage(context, isAr),
              ],
            ),
    );
  }

  Widget _buildThemeCopy(BuildContext context, bool isAr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: ColorConstants.emerald.withOpacity(0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: ColorConstants.emerald.withOpacity(0.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome_rounded,
                  size: 15, color: ColorConstants.emerald),
              const SizedBox(width: 6),
              Text(
                isAr ? 'جرّب بنفسك الآن' : 'Interactive Preview',
                style: AppTextStyles.font(
                  context,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: ColorConstants.emerald,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          isAr
              ? 'واجهة عصرية بوضعين Dark & Light مريحة للعين طول الشيفت'
              : 'Modern Dark & Light Modes Built for All-Day Comfort',
          style: AppTextStyles.font(
            context,
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: ColorConstants.textWhite,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          isAr
              ? 'وداعاً للشاشات العقيمة اللي بتتعب العين وصعوبة تعديل الأصناف — بدّل بين الوضع الليلي والنهاري بضغطة واحدة، وعدّل الأسعار والكميات فوراً حسب الصلاحيات.'
              : 'Say goodbye to clunky legacy POS screens. Switch smoothly between Dark and Light modes anytime, with fast item search, quick editing, and intuitive shortcuts.',
          style: AppTextStyles.font(
            context,
            fontSize: 14.5,
            color: ColorConstants.textSecondary,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _themeChip(
              context,
              active: _previewDark,
              icon: Icons.dark_mode_rounded,
              label: isAr ? 'الوضع الليلي (Dark)' : 'Dark Mode',
              onTap: () => setState(() => _previewDark = true),
            ),
            _themeChip(
              context,
              active: !_previewDark,
              icon: Icons.light_mode_rounded,
              label: isAr ? 'الوضع النهاري (Light)' : 'Light Mode',
              onTap: () => setState(() => _previewDark = false),
            ),
          ],
        ),
      ],
    );
  }

  Widget _themeChip(
    BuildContext context, {
    required bool active,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
            gradient: active ? ColorConstants.primaryGradient : null,
            color: active ? null : ColorConstants.secondaryNavy,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: active ? ColorConstants.lightBlue : ColorConstants.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 18,
                  color: active ? Colors.white : ColorConstants.textGray),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.font(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: active ? Colors.white : ColorConstants.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemePreviewImage(BuildContext context, bool isAr) {
    final path = _previewDark
        ? 'assets/images/modu_pos_dark.png'
        : 'assets/images/modu_pos_light.png';
    final label = _previewDark
        ? (isAr ? 'ModuPOS — الوضع الليلي' : 'ModuPOS — Dark Mode')
        : (isAr ? 'ModuPOS — الوضع النهاري' : 'ModuPOS — Light Mode');

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openLightbox(context, path, label),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0A1222),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: ColorConstants.lightBlue.withOpacity(0.4),
              width: 1.4,
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Image.asset(
                  path,
                  key: ValueKey(path),
                  fit: BoxFit.contain,
                  width: double.infinity,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
