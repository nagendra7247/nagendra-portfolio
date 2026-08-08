import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/section_title.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  ContactSection({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _projectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 1024;
    final isMobile = width < 768;

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: width >= 768 ? 80.0 : 20.0,
        vertical: width >= 768 ? 100 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionTitle(
                title: "Let's Build Something Together",
                subtitle: "Have an idea or a project in mind? I'm available for freelance and full-time opportunities.",
              ),
              const SizedBox(height: 60),
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _buildContactInfo(context, isMobile)),
                        const SizedBox(width: 80),
                        Expanded(flex: 3, child: _buildContactForm(context, isMobile)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildContactInfo(context, isMobile),
                        const SizedBox(height: 60),
                        _buildContactForm(context, isMobile),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context, bool isMobile) {
    final alignment = isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        _infoTile(context, "Email Address", PortfolioData.email, Icons.mail_outline, "mailto:${PortfolioData.email}", isMobile),
        _infoTile(context, "Phone Number", PortfolioData.phone, Icons.phone_outlined, "tel:${PortfolioData.phone}", isMobile),
        _infoTile(context, "Current Location", PortfolioData.location, Icons.location_on_outlined, null, isMobile),
        const SizedBox(height: 40),
        _actionButton(context, "Email Me", Icons.send_rounded, () => _launchURL("mailto:${PortfolioData.email}"), isMobile),
        const SizedBox(height: 16),
        _actionButton(context, "Call Me", Icons.phone_android_rounded, () => _launchURL("tel:${PortfolioData.phone}"), isMobile),
        const SizedBox(height: 16),
        _actionButton(context, "Download Resume", Icons.file_download_outlined, () => _launchURL(PortfolioData.resumePath), isMobile),
        const SizedBox(height: 60),
        Text("Social Profiles", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            _socialIcon(Icons.link), // GitHub
            const SizedBox(width: 16),
            _socialIcon(Icons.link), // LinkedIn
          ],
        ),
      ],
    );
  }

  Widget _actionButton(BuildContext context, String text, IconData icon, VoidCallback onPressed, bool isMobile) {
    return SizedBox(
      width: isMobile ? double.infinity : 250,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        label: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryNavy,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 20),
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _infoTile(BuildContext context, String label, String value, IconData icon, String? url, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: InkWell(
        onTap: url != null ? () => _launchURL(url) : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: AppColors.lightNavyBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primaryNavy, size: 20),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryNavy, letterSpacing: 1.1)),
                  const SizedBox(height: 4),
                  Text(
                    value, 
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 15, 
                      fontWeight: FontWeight.w600, 
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Icon(icon, size: 22, color: AppColors.primaryNavy),
    );
  }

  Widget _buildContactForm(BuildContext context, bool isMobile) {
    final padding = isMobile ? 24.0 : 48.0;

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _textField("Full Name", "Nagendra Thakur", _nameController),
            const SizedBox(height: 24),
            _textField("Email Address", "you@example.com", _emailController, isEmail: true),
            const SizedBox(height: 24),
            _textField("Project Type", "e.g. Mobile Application", _projectController),
            const SizedBox(height: 24),
            _textField("Your Message", "Tell me about your project ideas...", _messageController, maxLines: 5),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final String subject = "Project Inquiry: ${_projectController.text}";
                    final String body = "Hello Nagendra,\n\nMy name is ${_nameController.text}.\n\n${_messageController.text}\n\nBest regards,\n${_nameController.text}\n${_emailController.text}";
                    _launchURL("mailto:${PortfolioData.email}?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}");
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryNavy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  elevation: 0,
                  minimumSize: const Size(0, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  "Send Message", 
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 15 : 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(String label, String hint, TextEditingController controller, {int maxLines = 1, bool isEmail = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: (value) {
            if (value == null || value.isEmpty) return "Required";
            if (isEmail && !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return "Invalid email";
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.all(20),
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
              borderSide: const BorderSide(color: AppColors.primaryNavy, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
