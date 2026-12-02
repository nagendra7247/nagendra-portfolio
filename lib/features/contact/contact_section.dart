import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSubmitting = false;
  String? _feedbackMessage;
  bool _isSuccess = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _launchURL(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
      _feedbackMessage = null;
    });

    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String subject = _subjectController.text.trim();
    final String message = _messageController.text.trim();

    final String mailtoSubject = Uri.encodeComponent(subject.isNotEmpty ? subject : "Portfolio Inquiry from $name");
    final String mailtoBody = Uri.encodeComponent("Name: $name\nEmail: $email\n\nMessage:\n$message");
    final String mailtoUrl = "mailto:${PortfolioData.email}?subject=$mailtoSubject&body=$mailtoBody";

    final uri = Uri.parse(mailtoUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      setState(() {
        _isSubmitting = false;
        _isSuccess = true;
        _feedbackMessage = "Opening your email client to complete message delivery...";
      });
      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();
    } else {
      setState(() {
        _isSubmitting = false;
        _isSuccess = false;
        _feedbackMessage = "Could not open email client automatically. Please email thakurankit5493@gmail.com directly.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1024;

    return Container(
      width: double.infinity,
      color: AppColors.secondaryBackground,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 24.0,
        vertical: width >= 1024 ? 90 : (width >= 768 ? 72 : 56),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "GET IN TOUCH",
                subtitle: "Let's connect to discuss Flutter engineering, roles, or collaborations.",
              ),
              const SizedBox(height: 56),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: _buildContactInfo(context)),
                        const SizedBox(width: 50),
                        Expanded(flex: 6, child: _buildContactForm(context)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildContactInfo(context),
                        const SizedBox(height: 48),
                        _buildContactForm(context),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "AVAILABLE FOR FLUTTER ROLES WORLDWIDE",
          style: AppTextStyles.body(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.accent,
          ).copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        Text(
          "Open for Full-Time, Remote & International Relocation",
          style: AppTextStyles.heading(context, fontSize: 24),
        ),
        const SizedBox(height: 16),
        Text(
          "Feel free to reach out directly via phone or email, or connect with me on LinkedIn and GitHub. I look forward to contributing to impactful mobile projects.",
          style: AppTextStyles.body(fontSize: 15, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 32),
        // Direct Action Buttons Grid
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _actionButton(
              icon: FontAwesomeIcons.phone,
              label: "CALL ME",
              onPressed: () => _launchURL(PortfolioData.phoneUrl),
              color: AppColors.accentEmerald,
            ),
            _actionButton(
              icon: FontAwesomeIcons.envelope,
              label: "EMAIL ME",
              onPressed: () => _launchURL(PortfolioData.emailUrl),
              color: AppColors.accent,
            ),
            _actionButton(
              icon: FontAwesomeIcons.linkedin,
              label: "LINKEDIN",
              onPressed: () => _launchURL(PortfolioData.linkedinUrl),
              color: AppColors.accentSecondary,
            ),
            _actionButton(
              icon: FontAwesomeIcons.github,
              label: "GITHUB",
              onPressed: () => _launchURL(PortfolioData.githubUrl),
              color: AppColors.textPrimary,
            ),
          ],
        ),
        const SizedBox(height: 36),
        const Divider(color: AppColors.border),
        const SizedBox(height: 24),
        // Details Cards
        _contactDetailTile(
          icon: Icons.phone_android_rounded,
          title: "Phone",
          value: PortfolioData.phone,
          onTap: () => _launchURL(PortfolioData.phoneUrl),
        ),
        const SizedBox(height: 16),
        _contactDetailTile(
          icon: Icons.email_outlined,
          title: "Email",
          value: PortfolioData.email,
          onTap: () => _launchURL(PortfolioData.emailUrl),
        ),
        const SizedBox(height: 16),
        _contactDetailTile(
          icon: Icons.location_on_outlined,
          title: "Location",
          value: PortfolioData.location,
          onTap: null,
        ),
      ],
    );
  }

  Widget _actionButton({
    required dynamic icon,
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: FaIcon(icon, size: 14, color: color),
      label: Text(label, style: AppTextStyles.button(color: AppColors.textPrimary)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surfaceDark,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
    );
  }

  Widget _contactDetailTile({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, color: AppColors.accent, size: 20),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: AppTextStyles.body(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textMuted),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTextStyles.body(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: onTap != null ? AppColors.textPrimary : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactForm(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "SEND A DIRECT MESSAGE",
              style: AppTextStyles.heading(context, fontSize: 20),
            ),
            const SizedBox(height: 6),
            Text(
              "Fill out this form to compose an instant message draft.",
              style: AppTextStyles.body(fontSize: 13, color: AppColors.textMuted),
            ),
            const SizedBox(height: 24),
            _buildFormField(
              controller: _nameController,
              label: "Your Name",
              hint: "Enter your full name",
              icon: Icons.person_outline,
              validator: (val) => val == null || val.trim().isEmpty ? "Please enter your name" : null,
            ),
            const SizedBox(height: 16),
            _buildFormField(
              controller: _emailController,
              label: "Your Email",
              hint: "Enter your email address",
              icon: Icons.email_outlined,
              validator: (val) {
                if (val == null || val.trim().isEmpty) return "Please enter your email";
                if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val.trim())) {
                  return "Please enter a valid email address";
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildFormField(
              controller: _subjectController,
              label: "Subject",
              hint: "e.g. Flutter Developer Opportunity / Project Inquiry",
              icon: Icons.subject_outlined,
            ),
            const SizedBox(height: 16),
            _buildFormField(
              controller: _messageController,
              label: "Message",
              hint: "Write your message details here...",
              icon: Icons.chat_bubble_outline,
              maxLines: 4,
              validator: (val) => val == null || val.trim().isEmpty ? "Please write your message" : null,
            ),
            const SizedBox(height: 24),
            if (_feedbackMessage != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: (_isSuccess ? AppColors.accentEmerald : Colors.amber).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _isSuccess ? AppColors.accentEmerald : Colors.amber),
                ),
                child: Text(
                  _feedbackMessage!,
                  style: AppTextStyles.body(
                    fontSize: 13,
                    color: _isSuccess ? AppColors.accentEmerald : Colors.amber,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.primaryBackground,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primaryBackground),
                      )
                    : Text(
                        "SUBMIT & COMPOSE EMAIL",
                        style: AppTextStyles.button(color: AppColors.primaryBackground),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTextStyles.body(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: AppTextStyles.body(fontSize: 14, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.body(fontSize: 14, color: AppColors.textMuted),
            prefixIcon: maxLines == 1 ? Icon(icon, size: 18, color: AppColors.accent) : null,
            filled: true,
            fillColor: AppColors.cardDark,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
