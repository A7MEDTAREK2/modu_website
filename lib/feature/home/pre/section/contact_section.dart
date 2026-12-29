import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _branchesController =
      TextEditingController(text: '1');
  final TextEditingController _notesController = TextEditingController();

  int _selectedSectorIdx = 0;
  String? _nameError;

  List<String> _sectors(bool isAr) => isAr
      ? const [
          'مطعم / كافيه',
          'مطبعة / دعاية',
          'سوبر ماركت',
          'ملابس / أحذية',
          'صيدلية',
          'نشاط آخر',
        ]
      : const [
          'Restaurant / Café',
          'Print Shop',
          'Supermarket',
          'Clothing / Footwear',
          'Pharmacy',
          'Other Retail',
        ];

  @override
  void dispose() {
    _nameController.dispose();
    _branchesController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submitDemoRequest(bool isAr) async {
    setState(() {
      _nameError = _nameController.text.trim().isEmpty
          ? (isAr ? 'من فضلك اكتب اسمك أو اسم المشروع' : 'Please enter your name')
          : null;
    });
    if (_nameError != null) return;

    final name = _nameController.text.trim();
    final sector = _sectors(isAr)[_selectedSectorIdx];
    final branches = _branchesController.text.trim().isEmpty
        ? '1'
        : _branchesController.text.trim();
    final notes = _notesController.text.trim();

    final msg = isAr
        ? 'السلام عليكم فريق MODU، عاوز أحجز تجربة مجانية لنظام ModuPOS + ModuX:\n\n'
            'الاسم / المشروع: $name\n'
            'نوع النشاط: $sector\n'
            'عدد الفروع: $branches\n'
            '${notes.isNotEmpty ? 'تفاصيل إضافية: $notes' : ''}'
        : 'Hello MODU Team, I would like to book a free demo for ModuPOS + ModuX:\n\n'
            'Name / Business: $name\n'
            'Business Type: $sector\n'
            'Branches: $branches\n'
            '${notes.isNotEmpty ? 'Notes: $notes' : ''}';

    final uri = Uri.parse(
        AppConstants.whatsappTrialUrl(isAr: isAr, customText: msg.trim()));
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error opening WhatsApp: $e')),
        );
      }
    }
  }

  Future<void> _launchAction(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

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
                title: isAr ? 'احجز تجربتك المجانية' : 'GET STARTED',
                subtitle: isAr
                    ? 'جاهز تنقل مشروعك لمستوى تاني مع MODU؟'
                    : 'Ready to Upgrade Your Business with MODU?',
                description: isAr
                    ? 'ابعتلنا بيانات مشروعك في ثوانٍ على واتساب وهنجهّزلك نسخة تجريبية مجانية مناسبة لنشاطك.'
                    : 'Send your business details on WhatsApp in seconds and we will prepare a tailored free demo.',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 900) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _buildDemoForm(context, isAr)
                              .animate()
                              .fadeIn(duration: 450.ms)
                              .slideY(begin: 0.08, end: 0),
                        ),
                        const SizedBox(width: 32),
                        Expanded(
                          flex: 4,
                          child: _buildDirectChannels(context, isAr)
                              .animate()
                              .fadeIn(duration: 450.ms, delay: 120.ms)
                              .slideY(begin: 0.08, end: 0),
                        ),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      _buildDemoForm(context, isAr),
                      const SizedBox(height: 28),
                      _buildDirectChannels(context, isAr),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDemoForm(BuildContext context, bool isAr) {
    final sectors = _sectors(isAr);

    return GlassCard(
      borderColor: ColorConstants.lightBlue,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr ? 'اطلب تجربتك المجانية الآن' : 'Request Your Free Demo',
            style: AppTextStyles.font(
              context,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isAr
                ? 'اختر نوع نشاطك واكتب اسمك وهتتفتح معاك رسالة واتساب جاهزة فوراً.'
                : 'Select your business sector and send a ready-made WhatsApp message instantly.',
            style: AppTextStyles.font(
              context,
              fontSize: 14,
              color: ColorConstants.textGray,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            isAr ? 'نوع النشاط' : 'Business Sector',
            style: AppTextStyles.font(
              context,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: ColorConstants.textWhite,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: sectors.asMap().entries.map((entry) {
              final selected = _selectedSectorIdx == entry.key;
              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => setState(() => _selectedSectorIdx = entry.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: selected
                          ? ColorConstants.primary.withOpacity(0.24)
                          : ColorConstants.darkNavy.withOpacity(0.75),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: selected
                            ? ColorConstants.lightBlue
                            : ColorConstants.border,
                        width: selected ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      entry.value,
                      style: AppTextStyles.font(
                        context,
                        fontSize: 13.5,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected
                            ? ColorConstants.lightBlue
                            : ColorConstants.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          _buildInput(
            context,
            label: isAr ? 'الاسم أو اسم المشروع' : 'Your Name / Business Name',
            hint: isAr ? 'مثال: مطعم البركة / أحمد' : 'e.g. Al-Baraka Restaurant',
            icon: Icons.storefront_rounded,
            controller: _nameController,
            errorText: _nameError,
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          const SizedBox(height: 16),
          _buildInput(
            context,
            label: isAr ? 'عدد الفروع' : 'Number of Branches',
            hint: '1',
            icon: Icons.account_tree_rounded,
            controller: _branchesController,
          ),
          const SizedBox(height: 16),
          _buildInput(
            context,
            label: isAr ? 'ملاحظات إضافية (اختياري)' : 'Additional Notes (Optional)',
            hint: isAr
                ? 'مثال: عندي كاشيرين وطابعة مطبخ ومحتاج تطبيق الموبايل'
                : 'e.g. 2 cashiers, kitchen printer, and mobile owner app',
            icon: Icons.notes_rounded,
            controller: _notesController,
            maxLines: 3,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: ColorConstants.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
                shadowColor: ColorConstants.primary.withOpacity(0.4),
              ),
              onPressed: () => _submitDemoRequest(isAr),
              icon: const Icon(Icons.send_rounded, size: 19),
              label: Text(
                isAr ? 'إرسال الطلب عبر واتساب' : 'Send Demo Request on WhatsApp',
                style: AppTextStyles.font(
                  context,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput(
    BuildContext context, {
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
    String? errorText,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.font(
            context,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: ColorConstants.textWhite,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          onChanged: onChanged,
          style: AppTextStyles.font(
            context,
            fontSize: 14.5,
            color: ColorConstants.textWhite,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.font(
              context,
              fontSize: 13.5,
              color: ColorConstants.textGray.withOpacity(0.7),
            ),
            errorText: errorText,
            filled: true,
            fillColor: ColorConstants.darkNavy.withOpacity(0.75),
            prefixIcon: Icon(icon, color: ColorConstants.lightBlue, size: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorConstants.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorConstants.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: ColorConstants.lightBlue, width: 1.8),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: ColorConstants.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDirectChannels(BuildContext context, bool isAr) {
    final channels = [
      {
        'icon': Icons.chat_rounded,
        'title': isAr ? 'واتساب مباشر' : 'WhatsApp Direct',
        'value': AppConstants.phone,
        'url': AppConstants.whatsappTrialUrl(isAr: isAr),
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.facebook_rounded,
        'title': isAr ? 'صفحة MODU على فيسبوك' : 'MODU Facebook Page',
        'value': 'MODU — ModuPOS & ModuX',
        'url': AppConstants.facebook,
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.phone_rounded,
        'title': isAr ? 'اتصال هاتفي' : 'Phone Call',
        'value': AppConstants.phone,
        'url': 'tel:${AppConstants.phone}',
        'accent': ColorConstants.primary,
      },
      {
        'icon': Icons.email_rounded,
        'title': isAr ? 'البريد الإلكتروني' : 'Email',
        'value': AppConstants.email,
        'url': 'mailto:${AppConstants.email}',
        'accent': ColorConstants.lightBlue,
      },
    ];

    return Column(
      children: [
        // Founder & Support Trust Card (shows Ahmed Tarek's real face for client trust!)
        GlassCard(
          borderColor: ColorConstants.emerald,
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: ColorConstants.accentGradient,
                ),
                child: ClipOval(
                  child: Transform.scale(
                    scale: 1.12,
                    child: Image.asset(
                      'assets/images/profile.webp',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isAr
                          ? 'المؤسس والمطور: ${AppConstants.founderNameAr}'
                          : 'Founder & Lead Engineer: ${AppConstants.founderNameEn}',
                      style: AppTextStyles.font(
                        context,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: ColorConstants.emerald,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isAr
                          ? 'إشراف مباشر ودعم فني وتدريب في تجهيز الأصناف والطابعات والشبكة الداخلية حتى تشغيل أول وردية.'
                          : 'Direct engineering support & onboarding for products, printers, and LAN setup until your first live shift.',
                      style: AppTextStyles.font(
                        context,
                        fontSize: 13,
                        color: ColorConstants.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...channels.map((ch) {
          final accent = ch['accent'] as Color;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
              borderColor: accent,
              onTap: () => _launchAction(ch['url'] as String),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: accent.withOpacity(0.4)),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      ch['icon'] as IconData,
                      size: 22,
                      color: accent,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ch['title'] as String,
                          style: AppTextStyles.font(
                            context,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            ch['value'] as String,
                            style: AppTextStyles.latin(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: ColorConstants.textGray,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.open_in_new_rounded, size: 18, color: accent),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
