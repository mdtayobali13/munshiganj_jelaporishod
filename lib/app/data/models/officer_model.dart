import 'package:flutter/widgets.dart';

class Officer {
  final int id;
  final String name;
  final String designation;
  final String? email;
  final String? phone;
  final int displayOrder;
  final String? imageUrl;

  const Officer({
    required this.id,
    required this.name,
    required this.designation,
    this.email,
    this.phone,
    required this.displayOrder,
    this.imageUrl,
  });

  factory Officer.fromJson(Map<String, dynamic> json) {
    final rawEmail = json['email']?.toString().trim();
    final rawPhone = json['phone']?.toString().trim();
    final rawImage = json['image_url']?.toString().trim();

    return Officer(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] ?? '').toString().trim(),
      designation: (json['designation'] ?? '').toString().trim(),
      email: (rawEmail == null || rawEmail.isEmpty || rawEmail.toLowerCase() == 'null')
          ? null
          : rawEmail,
      phone: (rawPhone == null || rawPhone.isEmpty || rawPhone.toLowerCase() == 'null')
          ? null
          : rawPhone,
      displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      imageUrl: (rawImage == null || rawImage.isEmpty || rawImage.toLowerCase() == 'null')
          ? null
          : rawImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'designation': designation,
      'email': email,
      'phone': phone,
      'display_order': displayOrder,
      'image_url': imageUrl,
    };
  }

  bool get hasEmail => email != null && email!.isNotEmpty;
  bool get hasPhone => phone != null && phone!.isNotEmpty;
  bool get hasImage => imageUrl != null && imageUrl!.isNotEmpty;

  /// First visible grapheme of the officer's name for placeholder avatars.
  String get initialLetter {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'ক';
    return trimmed.characters.first;
  }

  /// Phone number converted to ASCII digits for `tel:` links.
  String? get dialablePhone {
    if (!hasPhone) return null;
    final ascii = convertBanglaToEnglish(phone!);
    return ascii.replaceAll(RegExp(r'[^0-9+]'), '');
  }
}

String convertBanglaToEnglish(String number) {
  const banglaDigits = '০১২৩৪৫৬৭৮৯';
  const englishDigits = '0123456789';

  var result = number;
  for (int i = 0; i < banglaDigits.length; i++) {
    result = result.replaceAll(banglaDigits[i], englishDigits[i]);
  }
  return result;
}
