import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/business_card_model.dart';
import '../services/contact_service.dart';
import '../utils/constants.dart';

/// Social media icon row: LinkedIn, GitHub, Facebook, Instagram, Twitter/X.
class SocialButtons extends StatelessWidget {
  const SocialButtons({
    super.key,
    required this.card,
  });

  final BusinessCardModel card;

  @override
  Widget build(BuildContext context) {
    final items = [
      _SocialItem(
        icon: Icons.work_outline_rounded,
        tooltip: 'LinkedIn',
        color: const Color(0xFF0A66C2),
        url: card.linkedInUrl,
      ),
      _SocialItem(
        icon: Icons.code_rounded,
        tooltip: 'GitHub',
        color: const Color(0xFF24292F),
        url: card.githubUrl,
        darkColor: const Color(0xFFE6EDF3),
      ),
      _SocialItem(
        icon: Icons.facebook_rounded,
        tooltip: 'Facebook',
        color: const Color(0xFF1877F2),
        url: card.facebookUrl,
      ),
      _SocialItem(
        icon: Icons.camera_alt_outlined,
        tooltip: 'Instagram',
        color: const Color(0xFFE4405F),
        url: card.instagramUrl,
      ),
      _SocialItem(
        icon: Icons.alternate_email_rounded,
        tooltip: 'X / Twitter',
        color: const Color(0xFF0F1419),
        url: card.twitterUrl,
        darkColor: const Color(0xFFF5F8FA),
      ),
    ];

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(width: AppConstants.paddingSm + 4),
          _SocialIconButton(
            item: items[i],
            isDark: isDark,
            onTap: () => ContactService.runSafely(
              context,
              () => ContactService.openSocial(items[i].url),
              fallbackMessage: 'Unable to open ${items[i].tooltip}',
            ),
          )
              .animate(delay: Duration(milliseconds: 60 * i))
              .fadeIn(duration: AppConstants.animNormal)
              .slideY(begin: 0.2, curve: Curves.easeOutCubic),
        ],
      ],
    );
  }
}

class _SocialItem {
  const _SocialItem({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.url,
    this.darkColor,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final Color? darkColor;
  final String url;
}

class _SocialIconButton extends StatelessWidget {
  const _SocialIconButton({
    required this.item,
    required this.isDark,
    required this.onTap,
  });

  final _SocialItem item;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isDark && item.darkColor != null ? item.darkColor! : item.color;
    final colorScheme = Theme.of(context).colorScheme;

    return Tooltip(
      message: item.tooltip,
      child: Material(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.65),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Icon(item.icon, color: color, size: 22),
          ),
        ),
      ),
    );
  }
}
