import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final sectors = [
      {
        'icon': Icons.restaurant_rounded,
        'title': isAr ? 'المطاعم والكافيهات' : 'Restaurants & Cafés',
        'badge': isAr ? 'تخصيص متكامل' : 'Deep Workflow',
        'desc': isAr
            ? 'تقسيم الصالة لمناطق وطاولات، صالة وتيك أواي ودليفري، أحجام الوجبات، وصفات الخامات، تذكرة المطبخ، وحسابات المناديب.'
            : 'Hall zones & tables, dine-in/takeaway/delivery, meal sizes, ingredient recipes, kitchen tickets, and delivery driver accounts.',
        'highlight': true,
      },
      {
        'icon': Icons.print_rounded,
        'title': isAr ? 'المطابع والدعاية والإعلان' : 'Print Shops & Advertising',
        'badge': isAr ? 'تخصيص متكامل' : 'Deep Workflow',
        'desc': isAr
            ? 'حاسبات الديجيتال والأوفست وقص الورق والبانرات، عروض أسعار PDF، أوامر شغل بمراحل «مهامي» (تصميم، طباعة، فينيش، جودة) وتقارير ربحية.'
            : 'Digital, offset & paper-cut pricing calculators, PDF quotes, job orders with stage tasks (design, print, finish, QC), and profitability reports.',
        'highlight': true,
      },
      {
        'icon': Icons.shopping_cart_rounded,
        'title': isAr ? 'السوبر ماركت' : 'Supermarkets',
        'badge': null,
        'desc': isAr
            ? 'مسح الباركود السريع، استلام توريد بوحدة ومعامل تحويل، جرد، حد أدنى واقتراح شراء، ومتابعة دفعات الصلاحية القريبة.'
            : 'Fast barcode checkout, unit conversion receiving, stocktakes, low-stock purchase suggestions, and near-expiry batch tracking.',
        'highlight': false,
      },
      {
        'icon': Icons.local_pharmacy_rounded,
        'title': isAr ? 'الصيدليات (إدارة مخزون تجاري)' : 'Pharmacies (Retail Stock)',
        'badge': null,
        'desc': isAr
            ? 'استلام الأصناف برقم الدفعة وتاريخ الانتهاء، مراجعة المتبقي والدفعات، إعدام المنتهي، وتتبع مرتجعات الموردين.'
            : 'Receive stock by batch number & expiry date, monitor remaining batches, log expired write-offs, and track supplier returns.',
        'highlight': false,
      },
      {
        'icon': Icons.checkroom_rounded,
        'title': isAr ? 'محلات الملابس' : 'Apparel & Clothing',
        'badge': null,
        'desc': isAr
            ? 'منتج بمقاسات وباركود لكل مقاس، معرفة الكمية المتاحة حسب المقاس والفرع، وتحويل المقاس من فرع لآخر فوراً.'
            : 'Multi-size products with per-size barcodes, live stock visibility by size and branch, and instant inter-branch size transfers.',
        'highlight': false,
      },
      {
        'icon': Icons.shopping_bag_rounded,
        'title': isAr ? 'الأحذية والشنط' : 'Footwear & Bags',
        'badge': null,
        'desc': isAr
            ? 'متابعة رصيد كل مقاس في جميع الفروع، بيع المقاس المطلوب بسرعة، ونقل الكميات من الفرع المتاح بضغطة زر.'
            : 'Check available sizes across all branches, sell the exact size at checkout, and transfer stock from available branches.',
        'highlight': false,
      },
      {
        'icon': Icons.smartphone_rounded,
        'title': isAr ? 'الموبايلات والإلكترونيات' : 'Mobiles & Electronics',
        'badge': null,
        'desc': isAr
            ? 'تصنيف الأجهزة والإكسسوارات بالباركود والتكلفة والسعر، فواتير الموردين، رصيد العملاء الآجل، والمرتجعات.'
            : 'Organize devices & accessories with barcode, cost, and price tracking, supplier invoices, customer credit balances, and returns.',
        'highlight': false,
      },
      {
        'icon': Icons.spa_rounded,
        'title': isAr ? 'مستحضرات التجميل والعطور' : 'Cosmetics & Perfumes',
        'badge': null,
        'desc': isAr
            ? 'أحجام عبوات بباركود مستقل، تتبع دفعات الأصناف محددة الصلاحية، ومقارنة حركة البيع للأصناف الأكثر طلباً.'
            : 'Bottle sizes with dedicated barcodes, expiry batch tracking per product, and best-seller performance comparisons.',
        'highlight': false,
      },
      {
        'icon': Icons.menu_book_rounded,
        'title': isAr ? 'المكتبات والأدوات المدرسية' : 'Bookstores & Stationery',
        'badge': null,
        'desc': isAr
            ? 'تصنيفات وبحث سريع وطباعة ملصقات باركود، استيراد الأصناف من Excel، وشراء بالعبوة مع متابعة الرصيد بالوحدة.'
            : 'Fast search, barcode label printing, Excel bulk product import, and pack-to-unit conversion for accurate inventory.',
        'highlight': false,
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
                title: isAr ? 'الأنشطة والقطاعات المدعومة' : 'SUPPORTED SECTORS',
                subtitle: isAr
                    ? 'نظام واحد يتكيّف مع 9 أنشطة تجارية مختلفة'
                    : 'One Flexible System Across 9 Business Sectors',
                description: isAr
                    ? 'عند إنشاء متجرك تختار نشاطك مباشرة، فيجهّز لك ModuPOS الشاشات ومسار العمل المناسب — مع تخصيص متكامل للمطاعم والمطابع.'
                    : 'Pick your business type on setup and ModuPOS tailors your workspace — featuring deep dedicated workflows for Restaurants and Print Shops.',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 3 : (w >= 660 ? 2 : 1);
                  const spacing = 20.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: sectors.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final s = entry.value;
                      final isHigh = s['highlight'] == true;
                      final badge = s['badge'] as String?;

                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          borderColor: isHigh
                              ? ColorConstants.emerald
                              : ColorConstants.border,
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: (isHigh
                                              ? ColorConstants.emerald
                                              : ColorConstants.lightBlue)
                                          .withOpacity(0.14),
                                      borderRadius: BorderRadius.circular(13),
                                      border: Border.all(
                                        color: (isHigh
                                                ? ColorConstants.emerald
                                                : ColorConstants.lightBlue)
                                            .withOpacity(0.4),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      s['icon'] as IconData,
                                      size: 24,
                                      color: isHigh
                                          ? ColorConstants.emerald
                                          : ColorConstants.lightBlue,
                                    ),
                                  ),
                                  if (badge != null)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: ColorConstants.emerald
                                            .withOpacity(0.16),
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        border: Border.all(
                                          color: ColorConstants.emerald
                                              .withOpacity(0.5),
                                        ),
                                      ),
                                      child: Text(
                                        badge,
                                        style: AppTextStyles.font(
                                          context,
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: ColorConstants.emerald,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                s['title'] as String,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: ColorConstants.textWhite,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                s['desc'] as String,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 13.8,
                                  color: ColorConstants.textSecondary,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: (idx * 55).ms)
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
