import 'package:flutter/material.dart';
import 'package:neon_acedemy_member/model/members.dart';
import 'package:neon_acedemy_member/model/contact_information.dart';

void main() {
  final members = [
    const NeonAcademyMember(
      fullName: "Veysel Uğurlu",
      title: "master",
      horoscope: "Bull",
      memberLevel: "A1",
      homeTown: "İstanbul",
      age: 23,
      contactInformation: ContactInformation(
        phoneNumber: "0541 8435 6378",
        email: "veysel@gmail.com",
      ),
      team: TeamType.flutter,
      motivationLevel: 10,
    ),
    const NeonAcademyMember(
      fullName: "Ayşe Yılmaz",
      title: "junior",
      horoscope: "Gemini",
      memberLevel: "A2",
      homeTown: "Ankara",
      age: 25,
      contactInformation: ContactInformation(
        phoneNumber: "0555 123 4567",
        email: "ayse@gmail.com",
      ),
      team: TeamType.ios,
      motivationLevel: 7,
    ),
    const NeonAcademyMember(
      fullName: "Mehmet Ali",
      title: "senior",
      horoscope: "Leon",
      memberLevel: "A1",
      homeTown: "İstanbul",
      age: 21,
      contactInformation: ContactInformation(
        phoneNumber: "05215 123 4567",
        email: "mehmetdeneme@gmail.com",
      ),
      team: TeamType.flutter,
      motivationLevel: 12,
    ),
    const NeonAcademyMember(
      fullName: "Deneme isim",
      title: "pm",
      horoscope: "Leon",
      memberLevel: "A3",
      homeTown: "İzmir",
      age: 29,
      contactInformation: ContactInformation(
        phoneNumber: "05215 123 4567",
        email: "tdeneme@gmail.com",
      ),
      team: TeamType.uiux,
      motivationLevel: null,
    ),
  ];

  //2
  increaseMotivation(members[0], 1);
  debugPrint(
    "${members[0].fullName} is motivation level: ${members[0].motivationLevel}",
  );

  debugPrint("------------------------------");
  //3
  stateMotoivationMessage(members[3], 1);
  debugPrint("------------------------------");
  debugPrint(evaluateMotivation(members[1].motivationLevel));
  debugPrint("------------------------------");

  debugPrint("motivation value of the selected member:");

  debugPrint(nullCollasing(members[0]).toString());
  debugPrint("------------------------------");
  //compare to Target
  final bool isTargetReached = compareToTargetMotivation(members[0], 5);
  debugPrint(isTargetReached.toString()); // true
  debugPrint("------------------------------");
}

// ************************************************ Funcs ************************************************
void increaseMotivation(NeonAcademyMember member, int amount) {
  if (member.motivationLevel == null) {
    member.copyWith(motivationLevel: 1);
  } else {
    final motitavationLevel = member.motivationLevel! + amount;
    member.copyWith(motivationLevel: motitavationLevel);
  }
  debugPrint("------------------------------");
}

//3
void stateMotoivationMessage(NeonAcademyMember member, int amount) {
  if (member.motivationLevel == null) {
    debugPrint("This member's motivation level has not been set.");
    return;
  }
  if (member.motivationLevel! > 5) {
    debugPrint("${member.fullName} The member named is very motivated");
  } else {
    debugPrint("${member.fullName} The member named is moderately motivated");
  }
}

//4
String evaluateMotivation(int? motivationLevel) {
  if (motivationLevel == null || motivationLevel < 3) {
    return "Not motivated at all";
  } else if (motivationLevel >= 6) {
    return "Highly motivated";
  } else {
    return "Moderately motivated";
  }
}

//5
int nullCollasing(NeonAcademyMember member) {
  return member.motivationLevel ?? 0;
}

//6
bool compareToTargetMotivation(
  NeonAcademyMember member,
  int targetMotivationLevel,
) {
  if (member.motivationLevel != null) return false;
  return member.motivationLevel! >= targetMotivationLevel;
}
