import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../models/business_card_model.dart';
import '../providers/theme_provider.dart';
import '../services/contact_service.dart';
import '../utils/constants.dart';
import '../widgets/action_buttons.dart';
import '../widgets/profile_card.dart';
import '../widgets/qr_card.dart';
import '../widgets/social_buttons.dart';

/// Main business card screen with profile, actions, socials, and QR.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final card = BusinessCardModel.sample();
    final themeProvider = context.watch<ThemeProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.appName,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        actions: [
          IconButton(
            tooltip: themeProvider.isDarkMode ? 'Light mode' : 'Dark mode',
            onPressed: themeProvider.toggleTheme,
            icon: AnimatedSwitcher(
              duration: AppConstants.animFast,
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween(begin: 0.75, end: 1.0).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: Icon(
                themeProvider.isDarkMode
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
                key: ValueKey(themeProvider.isDarkMode),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Share card',
            onPressed: () => ContactService.runSafely(
              context,
              () => ContactService.shareCard(card),
              fallbackMessage: 'Unable to share card',
            ),
            icon: const Icon(Icons.share_rounded),
          ),
          PopupMenuButton<_HomeMenuAction>(
            tooltip: 'More',
            onSelected: (action) {
              switch (action) {
                case _HomeMenuAction.copy:
                  ContactService.copyContact(context, card);
                case _HomeMenuAction.save:
                  ContactService.saveContact(context, card);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: _HomeMenuAction.copy,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.copy_rounded),
                  title: Text('Copy contact'),
                ),
              ),
              PopupMenuItem(
                value: _HomeMenuAction.save,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.person_add_alt_1_rounded),
                  title: Text('Save contact'),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colorScheme.primary.withValues(alpha: 0.06),
              colorScheme.surface,
              colorScheme.tertiary.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontal = constraints.maxWidth > 600
                  ? (constraints.maxWidth - 560) / 2
                  : AppConstants.paddingMd;

              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontal.clamp(AppConstants.paddingMd, 48),
                  AppConstants.paddingMd,
                  horizontal.clamp(AppConstants.paddingMd, 48),
                  AppConstants.paddingXl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ProfileCard(card: card)
                        .animate()
                        .fadeIn(duration: AppConstants.animSlow)
                        .slideY(begin: 0.04, curve: Curves.easeOutCubic),
                    const SizedBox(height: AppConstants.paddingLg),
                    Text(
                      'Quick actions',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppConstants.paddingSm + 4),
                    ActionButtons(card: card),
                    const SizedBox(height: AppConstants.paddingLg),
                    Text(
                      'Social',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppConstants.paddingMd),
                    SocialButtons(card: card),
                    const SizedBox(height: AppConstants.paddingLg),
                    QrCard(card: card),
                    const SizedBox(height: AppConstants.paddingLg),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                ContactService.copyContact(context, card),
                            icon: const Icon(Icons.copy_rounded),
                            label: const Text('Copy contact'),
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingSm + 4),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () =>
                                ContactService.saveContact(context, card),
                            icon: const Icon(Icons.person_add_alt_1_rounded),
                            label: const Text('Save contact'),
                          ),
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 300.ms, duration: AppConstants.animNormal),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

enum _HomeMenuAction { copy, save }
