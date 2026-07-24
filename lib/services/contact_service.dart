import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/business_card_model.dart';

/// Handles launch, share, copy, and save-contact actions for a business card.
class ContactService {
  ContactService._();

  static Future<void> _launch(Uri uri) async {
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!launched) {
      throw Exception('Could not launch $uri');
    }
  }

  static Future<void> call(String phone) async {
    final cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');
    await _launch(Uri(scheme: 'tel', path: cleaned));
  }

  static Future<void> whatsapp(String phone) async {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    await _launch(Uri.parse('https://wa.me/$cleaned'));
  }

  static Future<void> email(String email, {String? subject}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: subject != null ? {'subject': subject} : null,
    );
    await _launch(uri);
  }

  static Future<void> openWebsite(String url) async {
    var normalized = url.trim();
    if (!normalized.startsWith('http://') &&
        !normalized.startsWith('https://')) {
      normalized = 'https://$normalized';
    }
    await _launch(Uri.parse(normalized));
  }

  static Future<void> openSocial(String url) async {
    await openWebsite(url);
  }

  static Future<void> shareCard(BusinessCardModel card) async {
    await Share.share(
      card.shareText,
      subject: '${card.name} — Business Card',
    );
  }

  static Future<void> copyContact(
    BuildContext context,
    BusinessCardModel card,
  ) async {
    await Clipboard.setData(ClipboardData(text: card.contactSummary));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contact copied to clipboard')),
    );
  }

  /// UI-only save contact. Shows confirmation without writing to the device.
  static Future<void> saveContact(
    BuildContext context,
    BusinessCardModel card,
  ) async {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${card.name} saved to contacts (demo)'),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  static Future<void> runSafely(
    BuildContext context,
    Future<void> Function() action, {
    String fallbackMessage = 'Something went wrong. Please try again.',
  }) async {
    try {
      await action();
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(fallbackMessage)),
      );
    }
  }
}
