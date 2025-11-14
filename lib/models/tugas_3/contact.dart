enum ContactStatus {
  online,
  offline,
  away,
}

extension ContactStatusExtension on ContactStatus {
  String get displayName {
    switch (this) {
      case ContactStatus.online:
        return 'Online';
      case ContactStatus.offline:
        return 'Offline';
      case ContactStatus.away:
        return 'Away';
    }
  }
}

class Contact {
  final String id;
  final String name;
  final String phoneNumber;
  final ContactStatus status;
  final String avatarLetter;

  Contact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.status,
    String? avatarLetter,
  }) : avatarLetter = avatarLetter ?? name[0].toUpperCase();
}
