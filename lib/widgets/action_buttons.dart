import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/business_card_model.dart';
import '../services/contact_service.dart';
import '../utils/constants.dart';

/// Primary action row: Call, WhatsApp, Email, Website.
class ActionButtons extends StatelessWidget {
  const ActionButtons({
    super.key,
    required this.card,
  });

  final BusinessCardModel card;

  @override
  Widget build(BuildContext context) {
    final actions = [
      _ActionItem(
        icon: Icons.phone_rounded,
        label: 'Call',
        color: const Color(0xFF059669),
        onTap: () => ContactService.runSafely(
          context,
          () => ContactService.call(card.phone),
          fallbackMessage: 'Unable to place call',
        ),
      ),
      _ActionItem(
        icon: Icons.chat_rounded,
        label: 'WhatsApp',
        color: const Color(0xFF16A34A),
        onTap: () => ContactService.runSafely(
          context,
          () => ContactService.whatsapp(card.whatsapp),
          fallbackMessage: 'Unable to open WhatsApp',
        ),
      ),
      _ActionItem(
        icon: Icons.email_rounded,
        label: 'Email',
        color: const Color(0xFF2563EB),
        onTap: () => ContactService.runSafely(
          context,
          () => ContactService.email(card.email),
          fallbackMessage: 'Unable to open email',
        ),
      ),
      _ActionItem(
        icon: Icons.language_rounded,
        label: 'Website',
        color: const Color(0xFF0D9488),
        onTap: () => ContactService.runSafely(
          context,
          () => ContactService.openWebsite(card.website),
          fallbackMessage: 'Unable to open website',
        ),
      ),
    ];

    return Row(
      children: [
        for (var i = 0; i < actions.length; i++) ...[
          if (i > 0) const SizedBox(width: AppConstants.paddingSm),
          Expanded(
            child: _ActionButton(item: actions[i])
                .animate(delay: Duration(milliseconds: 80 * i))
                .fadeIn(duration: AppConstants.animNormal)
                .scale(
                  begin: const Offset(0.9, 0.9),
                  curve: Curves.easeOutBack,
                ),
          ),
        ],
      ],
    );
  }
}

class _ActionItem {
  const _ActionItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.item});

  final _ActionItem item;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: item.color.withValues(alpha: isDark ? 0.22 : 0.12),
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item.icon, color: item.color, size: 24),
              const SizedBox(height: 6),
              Text(
                item.label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: item.color,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
