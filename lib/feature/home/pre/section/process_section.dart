import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final steps = [
      {
        'step': '01',
        'title': isAr ? 'تواصل وحدّد نشاطك' : 'Tell Us Your Business',
        'description': isAr
            ? 'ابعتلنا نوع نشاطك وعدد فروعك وأجهزة الكاشير والطابعات عشان نجهزلك العرض المناسب.'
            : 'Share your business sector, branch count, and printer/POS setup so we tailor the demo.',
      },
      {
        'step': '02',
        'title': isAr ? 'تجربة مجانية فعلية' : 'Hands-On Free Demo',
        'description': isAr
            ? 'جرّب ModuPOS ببيانات نموذجية لنشاطك وشوف سرعة البيع والتقارير وتطبيق ModuX بنفسك.'
            : 'Test ModuPOS with realistic sample data for your industry and preview ModuX live.',
      },
      {
        'step': '03',
        'title': isAr ? 'التشغيل والربط' : 'Setup & Hardware Sync',
        'description': isAr
            ? 'نضبط الأصناف (مع استيراد Excel)، الطابعات، الشبكة الداخلية LAN، وحسابات الموظفين.'
            : 'Import products via Excel, configure printers, local LAN Hub, staff roles, and branches.',
      },
      {
        'step': '04',
        'title': isAr ? 'انطلق وتابع من موبايلك' : 'Go Live with ModuX',
        'description': isAr
            ? 'ابدأ البيع فوراً، وتابع المبيعات والمخزون والمشتريات والورديات من تليفونك مع دعم فني متواصل.'
            : 'Start selling immediately and monitor sales, shifts, stock, and suppliers from ModuX.',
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
                title: isAr ? 'كيف تبدأ مع MODU؟' : 'HOW IT WORKS',
                subtitle: isAr
                    ? '4 خطوات بسيطة وتبدأ تشغيل مشروعك بذكاء'
                    : 'Up and Running in 4 Simple Steps',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 4 : (w >= 640 ? 2 : 1);
                  const spacing = 20.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: steps.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final st = entry.value;
                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            children: [
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  gradient: ColorConstants.primaryGradient,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorConstants.primary
                                          .withOpacity(0.35),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  st['step']!,
                                  style: AppTextStyles.latin(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                st['title']!,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 17.5,
                                  fontWeight: FontWeight.w700,
                                  color: ColorConstants.textWhite,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                st['description']!,
                                textAlign: TextAlign.center,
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
