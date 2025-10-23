import 'package:flutter/services.dart';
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
    ),
  ];

  void printMembers(List<NeonAcademyMember> list) {
    for (var m in list) {
      print("- ${m.fullName}");
    }
    print("------------------------------");
  }

  //allmembers
  printMembers(members);
  //1 Flutter memebers in list
  final flutterTeamMembers = members
      .where((member) => member.team == Team.Flutter)
      .toList();
  print("Flutter Team Names:");
  for (var member in flutterTeamMembers) {
    print("${member.fullName}");
  }
  print("-------------------------");
  //2dictionary
  Map<Team, int> teamCounts = {};

  for (var member in members) {
    teamCounts[member.team] = (teamCounts[member.team] ?? 0) + 1;
  }
  print("all team count ${teamCounts}");
  print("Uiux members count : ${teamCounts[Team.Uiux]}");
  print("-------------------------");

  teamMembers(members, Team.Flutter);

  // 4 different message
  for (var member in members) {
    switch (member.team) {
      case Team.Android:
        print("this member is a great ${member.fullName} Android Developer");
        break;
      case Team.Flutter:
        print("this member is a great ${member.fullName} Flutter Developer");
        break;
      case Team.Uiux:
        print("this member is a great ${member.fullName} Uiux Developer");
        break;
      case Team.Ios:
        print("this member is a great ${member.fullName} Ios Developer");
        break;
      default:
        print("this members are great people");
    }
  }
  print("-------------------------");

  //5 older than a certain age accarding to age
  olderThanAge(members, Team.Flutter, 19);
  print("-------------------------");

  //6 giving a member a promotion title (promotion title)
  for (var member in members) {
    givePromotion(member);
  }
  print("Terfi Sonuçları:");
  for (var member in members) {
    print("${member.fullName} → ${member.promotionTitle}");
  }
  print("-------------------------");

  // 7 average age
  print(
    "Flutter takımının ortalama yaşı: ${calculateAverageAge(members, Team.Flutter)}",
  );
  print("-------------------------");
  final membersUnic = members
      .map((m) => m.team)
      .toSet(); // set tekrarları engeller

  // 8 message for each team
  for (var member in membersUnic) {
    switch (member) {
      case Team.Android:
        print("Android Team: The driving force of our Academy");
        break;
      case Team.Flutter:
        print("Team Flutter: The backbone of our Academy");
        break;
      case Team.Ios:
        print("iOS Team: The creative mind of our academy");
        break;
      case Team.Uiux:
        print("UI/UX Team: The face of our Academy");
        break;
    }
  }
  print("-------------------------");

  // 9 team contact ınfo
  List<ContactInformation> flutterContacts = getContactsByTeam(
    members,
    Team.Flutter,
  );
  for (var contact in flutterContacts) {
    print("Contact Info: ${contact.phoneNumber} - ${contact.email}");
  }
  print("-------------------------");

  // 10 Showing different messages based on the member's team and age.
  printMemberMessage(members[0]);
}

//3 team func
void teamMembers(List<NeonAcademyMember> members, Team team) {
  print("$team members : ");
  for (var member in members) {
    if (member.team == team) {
      print("${member.fullName}");
    }
  }
  print("-------------------------");
}

//5 older than a certain age accarding to age
void olderThanAge(List<NeonAcademyMember> members, Team team, int age) {
  print("older than ages");
  for (var member in members) {
    if (member.age > age && member.team == team) {
      print("${member.fullName} - ${member.team} - ${member.age}");
    }
  }
}

//6 giving a member a promotion title (promotion title)
void givePromotion(NeonAcademyMember member) {
  switch (member.team) {
    case Team.Android:
      member.promotionTitle = "Senior Android Developer";
      break;
    case Team.Flutter:
      member.promotionTitle = "Senior Flutter Developer";
      break;
    case Team.Ios:
      member.promotionTitle = "Senior Ios Developer";
      break;
    case Team.Uiux:
      member.promotionTitle = "Lead Designer";
      break;
  }
}

// 7 average age with func
double calculateAverageAge(List<NeonAcademyMember> members, Team team) {
  var teamMembers = members.where((m) => m.team == team).toList();
  if (teamMembers.isEmpty) return 0;
  var totalAge = teamMembers.fold(0, (sum, m) => sum + m.age);
  return totalAge / teamMembers.length;
}

// 9 Team Contact Info
List<ContactInformation> getContactsByTeam(
  List<NeonAcademyMember> members,
  Team team,
) {
  return members
      .where((member) => member.team == team)
      .map((member) => member.contactInformation)
      .toList();
}

// 10 Showing different messages based on the member's team and age.
void printMemberMessage(NeonAcademyMember member) {
  switch (member.team) {
    case Team.Android:
      if (member.age > 20) {
        print("${member.age} is the experienced leader of our team");
      } else {
        print("${member.age} is the rising star of the team");
      }
      break;
    case Team.Flutter:
      if (member.age > 23) {
        print("${member.fullName} is the leader of our team");
      } else {
        print("${member.fullName} is the rising star of the team");
      }
      break;
    case Team.Ios:
      print("${member.fullName} iOS takiminda çalışan star.");
      break;

    case Team.Uiux:
      print("${member.fullName} UI/UX takımında tecrübeli bir tasarımcıdır.");
      break;
  }
}
