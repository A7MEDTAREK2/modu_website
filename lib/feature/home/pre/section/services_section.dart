import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final features = [
      {
        'icon': Icons.bolt_rounded,
        'title': isAr
            ? 'هيبريد: أوفلاين + سحابة تلقائياً'
            : 'Hybrid Offline + Cloud Sync',
        'description': isAr
            ? 'البيع والطباعة ومراجعة السجل شغالين 100% على قاعدة SQLite المحلية حتى لو الإنترنت قطع، وفور عودة الاتصال التعديلات تترفع للسحابة تلقائياً.'
            : 'Keep selling, printing, and reviewing sales locally on SQLite even when the internet drops. Pending records automatically sync to the cloud once reconnected.',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.payments_rounded,
        'title': isAr
            ? 'تقسيم الدفع وفصل نقدية الدرج'
            : 'Split Payments & Drawer Control',
        'description': isAr
            ? 'سجّل سداد نقدي، فيزا، إنستاباي، أو محفظة — وقسّم الفاتورة الواحدة بين أكتر من وسيلة مع فصل واضح بين الكاش الفعلي في الدرج والتحويلات.'
            : 'Accept cash, Visa, InstaPay, or wallets — even split across multiple methods on one invoice — while keeping physical cash-in-drawer separate from transfers.',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.verified_user_rounded,
        'title': isAr
            ? 'مرتجع بدون عجز وصلاحيات دقيقة'
            : 'Clean Returns & Staff Permissions',
        'description': isAr
            ? 'فصل المرتجع بدون رد نقدية عن التسوية، وحذف البيع الخاطئ بسبب موثق، مع صلاحيات مستقلة للخصم وتغيير السعر ومطابقة النقد عند تقفيل الوردية.'
            : 'Separate non-refund returns from cash settlements, control discounts, deletions, and price edits per employee, and match expected vs. counted cash at shift close.',
        'accent': ColorConstants.primary,
      },
      {
        'icon': Icons.inventory_2_rounded,
        'title': isAr
            ? 'مخزون، مقاسات، صلاحية، ووصفات'
            : 'Stock, Sizes, Expiry & Recipes',
        'description': isAr
            ? 'تتبع الأرصدة حسب المقاس والفرع، متابعة دفعات وتواريخ الصلاحية، خصم تلقائي لخامات وصفات المطاعم حسب الحجم، وجرد وتقييم مخزون.'
            : 'Track stock by size and branch, monitor batch expiry dates, auto-deduct restaurant recipe ingredients by meal size, and run stocktakes with valuation reports.',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.lan_rounded,
        'title': isAr
            ? 'فروع متعددة وشبكة داخلية LAN'
            : 'Multi-Branch & Local LAN Hub',
        'description': isAr
            ? 'اربط أكتر من كاشير وطابعة داخل الفرع عبر ModuPOS Hub بدون إنترنت، وقارن مبيعات الفروع ونفّذ تحويلات البضاعة والمشتريات من تطبيق ModuX.'
            : 'Link multiple registers and printers inside a branch via ModuPOS Hub over LAN, compare branch performance, and manage stock transfers and suppliers from ModuX.',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.shield_rounded,
        'title': isAr
            ? 'نسخ احتياطي مشفر وتقارير جاهزة'
            : 'Encrypted Backups & Full Reports',
        'description': isAr
            ? 'نسخ احتياطي يدوي وتلقائي مشفر (يحتفظ بآخر 10 نسخ وآخر 7 أيام) مع تصدير تقارير المبيعات والمخزون والعملاء والفروع بصيغ PDF و Excel.'
            : 'Manual and automatic encrypted backups (retaining the latest 10 backups + last 7 daily snapshots) plus one-click PDF & Excel exports across core reports.',
        'accent': ColorConstants.primary,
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
                title: isAr ? 'ليه تختار MODU؟' : 'CORE CAPABILITIES',
                subtitle: isAr
                    ? 'مميزات حقيقية تحل مشاكل شغلك اليومية'
                    : 'Built to Solve Real Operational Challenges',
                description: isAr
                    ? 'كل تفصيلة في ModuPOS و ModuX مصممة عشان تضمن سرعة البيع، إحكام الرقابة على المال والمخزون، واستمرارية العمل بدون توقف.'
                    : 'Every module in ModuPOS & ModuX is engineered for speed at the counter, zero-leakage financial control, and uninterrupted branch operations.',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 3 : (w >= 660 ? 2 : 1);
                  const spacing = 22.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: features.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final f = entry.value;
                      final accent = f['accent'] as Color;
                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          borderColor: accent,
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(0.14),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: accent.withOpacity(0.45)),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  f['icon'] as IconData,
                                  size: 27,
                                  color: accent,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                f['title'] as String,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                  color: ColorConstants.textWhite,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                f['description'] as String,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 14.5,
                                  color: ColorConstants.textSecondary,
                                  height: 1.65,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 420.ms, delay: (idx * 90).ms)
                            .slideY(begin: 0.14, end: 0),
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
