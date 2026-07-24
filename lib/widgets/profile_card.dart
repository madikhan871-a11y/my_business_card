import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/business_card_model.dart';
import '../utils/constants.dart';
import 'contact_tile.dart';

/// Hero profile section with avatar, identity, bio, and contact tiles.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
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
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.07),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colorScheme.primary.withValues(alpha: isDark ? 0.35 : 0.18),
                  colorScheme.tertiary.withValues(alpha: isDark ? 0.22 : 0.10),
                ],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppConstants.radiusLg),
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.5),
                      width: 3,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 52,
                    backgroundColor: colorScheme.primaryContainer,
                    child: ClipOval(
                      child: Image.network(
                        card.profileImageUrl,
                        width: 104,
                        height: 104,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.person_rounded,
                          size: 52,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(duration: AppConstants.animSlow)
                    .scale(begin: const Offset(0.85, 0.85)),
                const SizedBox(height: AppConstants.paddingMd),
                Text(
                  card.name,
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall,
                )
                    .animate()
                    .fadeIn(delay: 100.ms, duration: AppConstants.animNormal),
                const SizedBox(height: 4),
                Text(
                  card.jobTitle,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  card.company,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Text(
              card.bio,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ),
          const Divider(indent: 20, endIndent: 20),
          ContactTile(
            icon: Icons.phone_rounded,
            label: 'Phone',
            value: card.phone,
            animationDelay: 80.ms,
          ),
          ContactTile(
            icon: Icons.chat_rounded,
            label: 'WhatsApp',
            value: card.whatsapp,
            animationDelay: 140.ms,
          ),
          ContactTile(
            icon: Icons.email_rounded,
            label: 'Email',
            value: card.email,
            animationDelay: 200.ms,
          ),
          ContactTile(
            icon: Icons.language_rounded,
            label: 'Website',
            value: card.website,
            animationDelay: 260.ms,
          ),
          ContactTile(
            icon: Icons.location_on_rounded,
            label: 'Address',
            value: card.address,
            animationDelay: 320.ms,
          ),
          const SizedBox(height: AppConstants.paddingSm),
        ],
      ),
    );
  }
}
