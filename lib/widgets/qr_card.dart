import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../models/business_card_model.dart';
import '../utils/constants.dart';

/// Card that renders a QR code for the business card vCard payload.
class QrCard extends StatelessWidget {
  const QrCard({
    super.key,
    required this.card,
  });

  final BusinessCardModel card;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingLg),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Scan to connect',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppConstants.paddingSm),
          Text(
            'Share your digital business card instantly',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppConstants.paddingLg),
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: QrImageView(
              data: card.qrPayload,
              version: QrVersions.auto,
              size: 180,
              backgroundColor: Colors.white,
              eyeStyle: const QrEyeStyle(
                color: Color(0xFF0F766E),
              ),
              dataModuleStyle: const QrDataModuleStyle(
                color: Color(0xFF134E4A),
              ),
            ),
          ),
          const SizedBox(height: AppConstants.paddingMd),
          Text(
            card.name,
            style: textTheme.labelLarge?.copyWith(
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: AppConstants.animSlow)
        .scale(begin: const Offset(0.96, 0.96), curve: Curves.easeOutCubic);
  }
}
