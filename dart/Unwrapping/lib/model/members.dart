import 'package:neon_acedemy_member/model/contact_information.dart';

class NeonAcademyMember {
  final String fullName;
  final String title;
  final String horoscope;
  final String memberLevel;
  final String homeTown;
  final int age;
  final ContactInformation contactInformation;
  final String? mentorLevel;
  final Team team;
  String? promotionTitle;
  int? motivationLevel;

  NeonAcademyMember({
    required this.horoscope,
    required this.fullName,
    required this.title,
    required this.memberLevel,
    required this.homeTown,
    required this.age,
    required this.contactInformation,
    this.mentorLevel,
    required this.team,
    this.promotionTitle,
    this.motivationLevel,
  });
}

enum Team { Flutter, Ios, Android, Uiux }
