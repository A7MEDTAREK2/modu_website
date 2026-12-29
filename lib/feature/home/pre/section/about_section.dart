import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  void _openLightbox(
      BuildContext context, String imagePath, String title, String caption) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.86),
      builder: (ctx) => Dialog(
        backgroundColor: ColorConstants.secondaryNavy,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: ColorConstants.border),
        ),
        insetPadding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1020, maxHeight: 760),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.font(
                              context,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            caption,
                            style: AppTextStyles.font(
                              context,
                              fontSize: 13,
                              color: ColorConstants.textGray,
                            ),
                          ),
                        ],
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
                      color: const Color(0xFF0A1220),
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

    final screens = [
      {
        'image': 'assets/images/modu_split_pay.jpg',
        'tag': isAr ? 'رقابة الدرج' : 'Cash Control',
        'title': isAr ? 'تقسيم الدفع في نفس الفاتورة' : 'Split Payment Modal',
        'caption': isAr
            ? 'وزّع السداد بين الكاش والفيزا وإنستاباي بدقة مع حساب الفكة من النقدي فقط.'
            : 'Split an invoice across Cash, Visa, or InstaPay with automatic cash-only change calculation.',
      },
      {
        'image': 'assets/images/modu_sales_log.jpg',
        'tag': isAr ? 'شفافية 100%' : 'Full Clarity',
        'title': isAr
            ? 'سجل المبيعات وفصل نقدية الدرج'
            : 'Sales Log & Drawer Breakdown',
        'caption': isAr
            ? 'فصل فوري بين الكاش الفعلي في الدرج والتحويلات والمرتجعات مع تفاصيل كل فاتورة.'
            : 'Instant separation between physical cash-in-drawer, electronic transfers, and returns.',
      },
      {
        'image': 'assets/images/modu_restaurant.png',
        'tag': isAr ? 'المطاعم والكافيهات' : 'Restaurants',
        'title': isAr
            ? 'لوحة تحكم المطاعم والصالة'
            : 'Restaurant & Hall Operations',
        'caption': isAr
            ? 'إدارة الصالة والطاولات، تيك أواي ودليفري، والوصول السريع للمطبخ والمخزن.'
            : 'Manage dining zones, tables, takeaway, delivery, kitchen tickets, and stock.',
      },
      {
        'image': 'assets/images/modu_print_calc.png',
        'tag': isAr ? 'المطابع والدعاية' : 'Print Shops',
        'title': isAr ? 'حاسبة تسعير المطابع' : 'Print Pricing Calculator',
        'caption': isAr
            ? 'احسب الورق والتشغيل والتشطيب والهالك والربح وأصدر عرض سعر PDF وأمر شغل.'
            : 'Calculate paper, machine cost, finishing, waste, and margin, then export PDF quotes & job orders.',
      },
      {
        'image': 'assets/images/modu_inventory.png',
        'tag': isAr ? 'المخزون والجرد' : 'Inventory',
        'title': isAr ? 'المخزون والمقاسات والصلاحية' : 'Stock, Sizes & Expiry',
        'caption': isAr
            ? 'متابعة الرصيد والمنخفض والنافد وقيمة المخزون وحركات التوريد والتحويل بين الفروع.'
            : 'Track live stock quantities, sizes, low-stock alerts, valuation, and branch transfers.',
      },
      {
        'image': 'assets/images/modu_analytics.png',
        'tag': isAr ? 'التقارير والأرباح' : 'Analytics',
        'title': isAr ? 'لوحة التقارير والتصدير' : 'Reports & PDF/Excel Export',
        'caption': isAr
            ? 'ملخص المبيعات والأرباح والأصناف الأكثر مبيعاً والفروع مع تصدير PDF و Excel.'
            : 'Sales, profit, top products, and multi-branch reports ready to export to PDF and Excel.',
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 28,
        vertical: 84,
      ),
      color: ColorConstants.secondaryNavy.withOpacity(0.55),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              SectionHeader(
                title: isAr ? 'لقطات حقيقية من داخل النظام' : 'LIVE PRODUCT GALLERY',
                subtitle: isAr
                    ? 'شوف ModuPOS على أرض الواقع'
                    : 'Real Screens Inside ModuPOS',
                description: isAr
                    ? 'اضغط على أي شاشة لتكبيرها ومشاهدة التفاصيل الكاملة — كل اللقطات من النسخة الفعلية للنظام.'
                    : 'Click any screenshot to enlarge and inspect the real ModuPOS interface in full detail.',
              ),
              const SizedBox(height: 44),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 3 : (w >= 660 ? 2 : 1);
                  const spacing = 22.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: screens.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final sc = entry.value;
                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          padding: EdgeInsets.zero,
                          borderColor: ColorConstants.lightBlue,
                          onTap: () => _openLightbox(
                            context,
                            sc['image']!,
                            sc['title']!,
                            sc['caption']!,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(19)),
                                child: Container(
                                  height: 196,
                                  width: double.infinity,
                                  color: const Color(0xFF0A1220),
                                  padding: const EdgeInsets.all(8),
                                  child: Stack(
                                    children: [
                                      Center(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.asset(
                                            sc['image']!,
                                            fit: BoxFit.contain,
                                            width: double.infinity,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 6,
                                        left: isAr ? 6 : null,
                                        right: isAr ? null : 6,
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: ColorConstants.darkNavy
                                                .withOpacity(0.85),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: ColorConstants.lightBlue
                                                  .withOpacity(0.45),
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.zoom_in_rounded,
                                            size: 16,
                                            color: ColorConstants.lightBlue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sc['tag']!,
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants.emerald,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      sc['title']!,
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants.textWhite,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      sc['caption']!,
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 13.5,
                                        color: ColorConstants.textSecondary,
                                        height: 1.55,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 420.ms, delay: (idx * 80).ms)
                            .slideY(begin: 0.12, end: 0),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
