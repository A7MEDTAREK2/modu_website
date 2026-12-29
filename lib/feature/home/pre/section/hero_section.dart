import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onBookDemoPressed;
  final VoidCallback? onExploreScreensPressed;

  const HeroSection({
    super.key,
    this.onBookDemoPressed,
    this.onExploreScreensPressed,
  });

  Future<void> _openWhatsApp(bool isAr) async {
    final uri = Uri.parse(AppConstants.whatsappTrialUrl(isAr: isAr));
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1060;
    final isMobile = width < 768;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: ColorConstants.heroGradient,
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -80,
            child: IgnorePointer(
              child: Container(
                width: 440,
                height: 440,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ColorConstants.primary.withOpacity(0.24),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: IgnorePointer(
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ColorConstants.emerald.withOpacity(0.14),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 28,
                  vertical: isDesktop ? 76 : 44,
                ),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 11,
                            child: _buildCopy(context, centered: false),
                          ),
                          const SizedBox(width: 44),
                          Expanded(
                            flex: 12,
                            child: _buildDualDeviceShowcase(context),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildCopy(context, centered: true),
                          const SizedBox(height: 44),
                          _buildDualDeviceShowcase(context),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCopy(BuildContext context, {required bool centered}) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;
    final align =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: ColorConstants.emerald.withOpacity(0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: ColorConstants.emerald.withOpacity(0.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.bolt_rounded,
                  size: 18, color: ColorConstants.emerald),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  isAr
                      ? 'نظام هيبريد متكامل • ModuPOS + ModuX'
                      : 'Hybrid POS Ecosystem • ModuPOS + ModuX',
                  style: AppTextStyles.font(
                    context,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: ColorConstants.emerald,
                  ),
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.15, end: 0),
        const SizedBox(height: 22),

        Text(
          isAr
              ? 'إدارة مشروعك بالكامل..\nمن أول بيعة لحد تقفيل الدرج'
              : 'Run Your Entire Business.\nFrom First Sale to Shift Close.',
          textAlign: textAlign,
          style: AppTextStyles.font(
            context,
            fontSize: isMobile ? 32 : 46,
            fontWeight: FontWeight.w800,
            color: ColorConstants.textWhite,
            height: 1.22,
          ),
        ).animate().fadeIn(duration: 450.ms, delay: 80.ms).slideY(begin: 0.15, end: 0),
        const SizedBox(height: 14),

        Directionality(
          textDirection: TextDirection.ltr,
          child: ShaderMask(
            shaderCallback: (bounds) =>
                ColorConstants.accentGradient.createShader(bounds),
            child: Text(
              AppConstants.slogan,
              style: AppTextStyles.latin(
                fontSize: isMobile ? 20 : 24,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.6,
              ),
            ),
          ),
        ).animate().fadeIn(duration: 450.ms, delay: 140.ms),
        const SizedBox(height: 18),

        Text(
          isAr
              ? 'الكاشير يكمّل البيع محلياً على ModuPOS حتى لو النت قطع، والأجهزة تتربط بشبكة داخلية LAN، وإنت كصاحب نشاط تتابع فروعك والمخزون والمشتريات والموردين من تليفونك على تطبيق ModuX.'
              : 'Keep selling locally on ModuPOS even when the internet drops, sync multiple registers over your local LAN hub, and control branches, inventory, purchases, and suppliers from your phone with ModuX.',
          textAlign: textAlign,
          style: AppTextStyles.font(
            context,
            fontSize: isMobile ? 15.5 : 17,
            fontWeight: FontWeight.w400,
            color: ColorConstants.textSecondary,
            height: 1.7,
          ),
        ).animate().fadeIn(duration: 500.ms, delay: 200.ms),
        const SizedBox(height: 30),

        Wrap(
          spacing: 14,
          runSpacing: 14,
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
                backgroundColor: ColorConstants.primary,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: ColorConstants.primary.withOpacity(0.45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _openWhatsApp(isAr),
              icon: const Icon(Icons.chat_rounded, size: 20),
              label: Text(
                isAr ? 'احجز تجربتك المجانية (واتساب)' : 'Book Free Demo (WhatsApp)',
                style: AppTextStyles.font(
                  context,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                side: BorderSide(
                  color: ColorConstants.lightBlue.withOpacity(0.55),
                  width: 1.4,
                ),
                foregroundColor: ColorConstants.textWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onExploreScreensPressed ?? onBookDemoPressed,
              icon: const Icon(Icons.desktop_windows_rounded,
                  size: 19, color: ColorConstants.lightBlue),
              label: Text(
                isAr ? 'استكشف شاشات النظام' : 'Explore Live Screens',
                style: AppTextStyles.font(
                  context,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  color: ColorConstants.textWhite,
                ),
              ),
            ),
          ],
        ).animate().fadeIn(duration: 500.ms, delay: 260.ms),
        const SizedBox(height: 30),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _pill(context, Icons.bolt_rounded, isAr ? 'بيع أوفلاين 100%' : '100% Offline POS'),
            _pill(context, Icons.lan_rounded, isAr ? 'شبكة داخلية LAN' : 'Local LAN Hub'),
            _pill(context, Icons.cloud_sync_rounded, isAr ? 'مزامنة سحابية' : 'Cloud Sync'),
            _pill(context, Icons.storefront_rounded, isAr ? '9 أنشطة مدعومة' : '9 Business Sectors'),
          ],
        ).animate().fadeIn(duration: 550.ms, delay: 320.ms),
      ],
    );
  }

  Widget _pill(BuildContext context, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      decoration: BoxDecoration(
        color: ColorConstants.cardSurface.withOpacity(0.9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ColorConstants.border.withOpacity(0.8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: ColorConstants.lightBlue),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.font(
              context,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: ColorConstants.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDualDeviceShowcase(BuildContext context) {
    final isAr = LocaleScope.isAr(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth.clamp(280.0, 620.0);
        final laptopW = w * 0.86;
        final laptopH = laptopW * 0.59;
        final phoneW = w * 0.30;
        final phoneH = phoneW * 1.98;
        final totalH = (phoneH > laptopH + 34 ? phoneH : laptopH + 34) + 18;

        return Center(
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              width: w,
              height: totalH,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: Center(
                      child: Container(
                        width: w * 0.78,
                        height: laptopH * 0.85,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [
                            BoxShadow(
                              color: ColorConstants.primary.withOpacity(0.28),
                              blurRadius: 70,
                              spreadRadius: 10,
                            ),
                            BoxShadow(
                              color: ColorConstants.emerald.withOpacity(0.14),
                              blurRadius: 60,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 0,
                    bottom: 18,
                    child: Column(
                      children: [
                        Container(
                          width: laptopW * 0.94,
                          height: laptopH,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF334155),
                                Color(0xFF0F172A),
                                Color(0xFF090F1D),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                              bottom: Radius.circular(4),
                            ),
                            border: Border.all(
                              color: ColorConstants.lightBlue.withOpacity(0.45),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.65),
                                blurRadius: 32,
                                offset: const Offset(0, 16),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              color: const Color(0xFF0E1624),
                              child: Image.asset(
                                'assets/images/modu_pos_cashier.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: laptopW,
                          height: 13,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF94A3B8),
                                Color(0xFF475569),
                                Color(0xFF1E293B),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(2),
                              bottom: Radius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    right: 0,
                    bottom: 6,
                    child: Container(
                      width: phoneW,
                      height: phoneH,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF475569),
                            Color(0xFF1E293B),
                            Color(0xFF0F172A),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(
                          color: ColorConstants.lightBlue.withOpacity(0.55),
                          width: 1.6,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.75),
                            blurRadius: 34,
                            offset: const Offset(0, 16),
                          ),
                          BoxShadow(
                            color: ColorConstants.lightBlue.withOpacity(0.24),
                            blurRadius: 24,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          color: const Color(0xFF0D1526),
                          child: Column(
                            children: [
                              Container(
                                height: 15,
                                color: const Color(0xFF0D1526),
                                alignment: Alignment.center,
                                child: Container(
                                  width: phoneW * 0.30,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Image.asset(
                                  'assets/images/modu_mobile_app.png',
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                  width: double.infinity,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    right: phoneW * 0.55,
                    top: 6,
                    child: Directionality(
                      textDirection:
                          isAr ? TextDirection.rtl : TextDirection.ltr,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: ColorConstants.darkNavy.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: ColorConstants.lightBlue,
                            width: 1.4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: ColorConstants.lightBlue.withOpacity(0.35),
                              blurRadius: 18,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.sync_rounded,
                                size: 16, color: ColorConstants.emerald),
                            const SizedBox(width: 6),
                            Text(
                              isAr ? 'مزامنة سحابية + LAN' : 'Cloud + LAN Sync',
                              style: AppTextStyles.font(
                                context,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: ColorConstants.lightBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 600.ms, delay: 180.ms).slideY(begin: 0.08, end: 0);
      },
    );
  }
}
