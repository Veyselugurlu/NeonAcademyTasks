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
  final TeamType team;
  final String? promotionTitle;
  final int? motivationLevel;

  const NeonAcademyMember({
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

  NeonAcademyMember copyWith({
    String? fullName,
    String? title,
    String? horoscope,
    String? memberLevel,
    String? homeTown,
    int? age,
    ContactInformation? contactInformation,
    String? mentorLevel,
    TeamType? team,
    String? promotionTitle,
    int? motivationLevel,
  }) {
    return NeonAcademyMember(
      fullName: fullName ?? this.fullName,
      title: title ?? this.title,
      horoscope: horoscope ?? this.horoscope,
      memberLevel: memberLevel ?? this.memberLevel,
      homeTown: homeTown ?? this.homeTown,
      age: age ?? this.age,
      contactInformation: contactInformation ?? this.contactInformation,
      mentorLevel: mentorLevel ?? this.mentorLevel,
      team: team ?? this.team,
      promotionTitle: promotionTitle ?? this.promotionTitle,
      motivationLevel: motivationLevel ?? this.motivationLevel,
    );
  }
}

enum TeamType { flutter, ios, android, uiux }
