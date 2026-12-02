import 'package:flutter/material.dart';
import '../app/theme/app_colors.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final CrossAxisAlignment crossAxisAlignment;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final alignment = crossAxisAlignment == CrossAxisAlignment.center 
        ? CrossAxisAlignment.center 
        : CrossAxisAlignment.start;

    return Semantics(
      header: true,
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 30,
                height: 2,
                color: AppColors.accent,
              ),
              const SizedBox(width: 12),
              Text(
                title.toUpperCase(),
                style: AppTextStyles.body(
                  fontSize: 11, 
                  fontWeight: FontWeight.bold, 
                  color: AppColors.accent,
                ).copyWith(letterSpacing: 2.0),
              ),
              const SizedBox(width: 12),
              Container(
                width: 30,
                height: 2,
                color: AppColors.accent,
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (subtitle != null) ...[
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Text(
                subtitle!,
                textAlign: crossAxisAlignment == CrossAxisAlignment.center ? TextAlign.center : TextAlign.start,
                style: AppTextStyles.heading(context, fontSize: MediaQuery.of(context).size.width < 768 ? 26 : 34),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
