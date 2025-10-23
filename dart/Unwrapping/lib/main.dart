import 'package:neon_acedemy_member/model/members.dart';
import 'package:neon_acedemy_member/model/contact_information.dart';

void main() {
  final members = [
    NeonAcademyMember(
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
      team: Team.Flutter,
      motivationLevel: 10,
    ),
    NeonAcademyMember(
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
      team: Team.Ios,
      motivationLevel: 7,
    ),
    NeonAcademyMember(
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
      team: Team.Flutter,
      motivationLevel: 12,
    ),
    NeonAcademyMember(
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
      team: Team.Uiux,
      motivationLevel: null,
    ),
  ];

  //2
  increaseMotivation(members[0], 1);
  print(
    "${members[0].fullName} is motivation level: ${members[0].motivationLevel}",
  );

  print("------------------------------");
  //3
  stateMotoivationMessage(members[3], 1);
  print("------------------------------");
  print(evaluateMotivation(members[1].motivationLevel));
  print("------------------------------");

  print("motivation value of the selected member:");

  print(nullCollasing(members[0]));
  print("------------------------------");
  //compare to Target
  bool isTargetReached = compareToTargetMotivation(members[0], 5);
  print(isTargetReached); // true
  print("------------------------------");
}

// ************************************************ Funcs ************************************************
void increaseMotivation(NeonAcademyMember member, int amount) {
  if (member.motivationLevel == null) {
    member.motivationLevel = 1;
  } else {
    member.motivationLevel = member.motivationLevel! + amount;
  }
  print("------------------------------");
}

//3
void stateMotoivationMessage(NeonAcademyMember member, int amount) {
  if (member.motivationLevel == null) {
    print("This member's motivation level has not been set.");
    return;
  }
  if (member.motivationLevel! > 5) {
    print("${member.fullName} The member named is very motivated");
  } else {
    print("${member.fullName} The member named is moderately motivated");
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
