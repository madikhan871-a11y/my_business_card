/// App-wide constants for Cardify.
class AppConstants {
  AppConstants._();

  // ── App ──────────────────────────────────────────────────────────────────
  static const String appName = 'Cardify';
  static const String appTagline = 'Your Digital Business Card';
  static const Duration splashDuration = Duration(seconds: 2);

  // ── Profile (sample / default card data) ─────────────────────────────────
  static const String name = 'Alex Rivera';
  static const String jobTitle = 'Senior Flutter Developer';
  static const String company = 'Nexus Digital';
  static const String bio =
      'Passionate Flutter engineer crafting beautiful, '
      'high-performance mobile experiences. Open to collaboration '
      'and new opportunities.';
  static const String phone = '+1 555 010 2847';
  static const String whatsapp = '+15550102847';
  static const String email = 'alex.rivera@nexusdigital.com';
  static const String website = 'https://alexrivera.dev';
  static const String address = '1200 Market St, Suite 400\nSan Francisco, CA 94102';

  /// Network or asset path for the profile image.
  /// Replace with a local asset path when you add images to the project.
  static const String profileImageUrl =
      'https://i.pravatar.cc/300?u=cardify-alex';

  // ── Social links ─────────────────────────────────────────────────────────
  static const String linkedInUrl = 'https://linkedin.com/in/alexrivera';
  static const String githubUrl = 'https://github.com/alexrivera';
  static const String facebookUrl = 'https://facebook.com/alexrivera';
  static const String instagramUrl = 'https://instagram.com/alexrivera';
  static const String twitterUrl = 'https://x.com/alexrivera';

  // ── Spacing ──────────────────────────────────────────────────────────────
  static const double paddingXs = 4.0;
  static const double paddingSm = 8.0;
  static const double paddingMd = 16.0;
  static const double paddingLg = 24.0;
  static const double paddingXl = 32.0;

  static const double radiusSm = 8.0;
  static const double radiusMd = 16.0;
  static const double radiusLg = 24.0;
  static const double radiusFull = 999.0;

  // ── Animation ────────────────────────────────────────────────────────────
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animNormal = Duration(milliseconds: 400);
  static const Duration animSlow = Duration(milliseconds: 600);
}
