import '../utils/constants.dart';

/// Immutable model representing a digital business card.
class BusinessCardModel {
  const BusinessCardModel({
    required this.name,
    required this.jobTitle,
    required this.company,
    required this.bio,
    required this.phone,
    required this.whatsapp,
    required this.email,
    required this.website,
    required this.address,
    required this.profileImageUrl,
    required this.linkedInUrl,
    required this.githubUrl,
    required this.facebookUrl,
    required this.instagramUrl,
    required this.twitterUrl,
  });

  final String name;
  final String jobTitle;
  final String company;
  final String bio;
  final String phone;
  final String whatsapp;
  final String email;
  final String website;
  final String address;
  final String profileImageUrl;
  final String linkedInUrl;
  final String githubUrl;
  final String facebookUrl;
  final String instagramUrl;
  final String twitterUrl;

  /// Default card populated from [AppConstants].
  factory BusinessCardModel.sample() {
    return const BusinessCardModel(
      name: AppConstants.name,
      jobTitle: AppConstants.jobTitle,
      company: AppConstants.company,
      bio: AppConstants.bio,
      phone: AppConstants.phone,
      whatsapp: AppConstants.whatsapp,
      email: AppConstants.email,
      website: AppConstants.website,
      address: AppConstants.address,
      profileImageUrl: AppConstants.profileImageUrl,
      linkedInUrl: AppConstants.linkedInUrl,
      githubUrl: AppConstants.githubUrl,
      facebookUrl: AppConstants.facebookUrl,
      instagramUrl: AppConstants.instagramUrl,
      twitterUrl: AppConstants.twitterUrl,
    );
  }

  /// Compact text payload for QR codes.
  String get qrPayload {
    return '''
BEGIN:VCARD
VERSION:3.0
FN:$name
ORG:$company
TITLE:$jobTitle
TEL;TYPE=CELL:$phone
EMAIL:$email
URL:$website
ADR;TYPE=WORK:;;${address.replaceAll('\n', ' ')}
END:VCARD
'''.trim();
  }

  /// Human-readable share text.
  String get shareText {
    return '''
$name
$jobTitle @ $company

$bio

📞 $phone
✉️ $email
🌐 $website
📍 ${address.replaceAll('\n', ', ')}

LinkedIn: $linkedInUrl
GitHub: $githubUrl

Shared via ${AppConstants.appName}
'''.trim();
  }

  /// Plain contact summary for clipboard copy.
  String get contactSummary {
    return '''
$name
$jobTitle
$company
$phone
$email
$website
${address.replaceAll('\n', ', ')}
'''.trim();
  }

  BusinessCardModel copyWith({
    String? name,
    String? jobTitle,
    String? company,
    String? bio,
    String? phone,
    String? whatsapp,
    String? email,
    String? website,
    String? address,
    String? profileImageUrl,
    String? linkedInUrl,
    String? githubUrl,
    String? facebookUrl,
    String? instagramUrl,
    String? twitterUrl,
  }) {
    return BusinessCardModel(
      name: name ?? this.name,
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      bio: bio ?? this.bio,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      email: email ?? this.email,
      website: website ?? this.website,
      address: address ?? this.address,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      linkedInUrl: linkedInUrl ?? this.linkedInUrl,
      githubUrl: githubUrl ?? this.githubUrl,
      facebookUrl: facebookUrl ?? this.facebookUrl,
      instagramUrl: instagramUrl ?? this.instagramUrl,
      twitterUrl: twitterUrl ?? this.twitterUrl,
    );
  }
}
