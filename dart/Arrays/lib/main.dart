import 'package:neon_acedemy_member/model/members.dart';
import 'package:neon_acedemy_member/model/contact_information.dart';

void main() {
  final members = [
    NeonAcademyMember(
      fullName: "Veysel Uğurlu",
      title: "Android",
      horoscope: "Bull",
      memberLevel: "A1",
      homeTown: "İstanbul",
      age: 23,
      contactInformation: ContactInformation(
        phoneNumber: "0541 8435 6378",
        email: "veysel@gmail.com",
      ),
      team: Team.flutter,
    ),
    NeonAcademyMember(
      fullName: "Ayşe Yılmaz",
      title: "IOS",
      horoscope: "Gemini",
      memberLevel: "A2",
      homeTown: "Ankara",
      age: 25,
      contactInformation: ContactInformation(
        phoneNumber: "0555 123 4567",
        email: "ayse@gmail.com",
      ),
      team: Team.flutter,
    ),
    NeonAcademyMember(
      fullName: "Mehmet Ali",
      title: "Android",
      horoscope: "Leon",
      memberLevel: "A1",
      homeTown: "İstanbul",
      age: 21,
      contactInformation: ContactInformation(
        phoneNumber: "05215 123 4567",
        email: "mehmetdeneme@gmail.com",
      ),
      team: Team.flutter,
    ),
    NeonAcademyMember(
      fullName: "Deneme isim",
      title: "IOS",
      horoscope: "Leon",
      memberLevel: "A3",
      homeTown: "İzmir",
      age: 29,
      contactInformation: ContactInformation(
        phoneNumber: "05215 123 4567",
        email: "tdeneme@gmail.com",
      ),
      team: Team.flutter,
    ),
  ];

  void printMembers(List<NeonAcademyMember> list) {
    for (var m in list) {
      print("- ${m.fullName}");
    }
    print("------------------------------");
  }

  //all members
  printMembers(members);

  //3th member removed
  members.removeAt(2);
  printMembers(members);

  //according to age
  members.sort((a, b) => b.age.compareTo(a.age));
  print("sorted Age (old>young):");
  printMembers(members);

  //according to name
  members.sort((a, b) => b.fullName.compareTo(a.fullName));
  print("Sorted Name(Z-A):");
  printMembers(members);

  // age >24
  List<NeonAcademyMember> olderThan24 = members
      .where((m) => m.age > 24)
      .toList(); // added list
  print("over MEMBERS LIST years(Age > 24)");
  printMembers(olderThan24);

  // Ios Developer Count
  int iosCount = members.where((m) => m.title.toLowerCase() == "ios").length;
  print("ios Developers Count");
  print(iosCount);
  print("------------------------------");

  //find myself
  int myIndex = members.indexWhere((m) => m.fullName == "Veysel Uğurlu");
  print("Veysel Uğurlu index : $myIndex");
  print("------------------------------");

  //add member
  members.add(
    NeonAcademyMember(
      fullName: "Elif aslı Mentor",
      title: "Mentor",
      horoscope: "Leon",
      memberLevel: "S",
      homeTown: "İzmir",
      age: 30,
      contactInformation: ContactInformation(
        phoneNumber: "0500 999 9999",
        email: "elif.mentor@gmail.com",
      ),
      mentorLevel: "Advanced",
    ),
  );
  print("New  mentor added:");
  printMembers(members);

  //Member level == A1
  members.removeWhere((m) => m.memberLevel == "A1");
  print("after remove the A1 level");
  printMembers(members);

  // oldest member
  var oldest = members.reduce((a, b) => a.age > b.age ? a : b);
  print("oldest member: ${oldest.fullName}, Yaş: ${oldest.age}");
  print("------------------------------");

  //longest name
  var longestName = members.reduce(
    (a, b) => a.fullName.length > b.fullName.length ? a : b,
  );
  print("longest fullname: ${longestName.fullName}");
  print("------------------------------");

  //group members same horoscope
  Map<String, List<NeonAcademyMember>> groupedByHoroscope = {};
  for (var member in members) {
    groupedByHoroscope.putIfAbsent(member.horoscope, () => []).add(member);
  }

  print("11️⃣ Aynı burçtaki üyeler:");
  groupedByHoroscope.forEach((horoscope, list) {
    print("Groups: $horoscope");
    for (var m in list) {
      print(" - ${m.fullName}");
    }
  });
  print("------------------------------");

  //find the most repeated hometown
  Map<String, int> homeTownCount = {};
  for (var member in members) {
    homeTownCount[member.homeTown] = (homeTownCount[member.homeTown] ?? 0) + 1;
  }

  String mostCommonTown = homeTownCount.entries
      .reduce((a, b) => a.value > b.value ? a : b)
      .key;

  print("most repeated home town: $mostCommonTown");

  //average ages
  double aveAge =
      members.map((m) => m.age).reduce((a, b) => a + b) / members.length;
  print("Ave age $aveAge");

  //only contact list
  List<ContactInformation> contacts = members
      .map((m) => m.contactInformation)
      .toList();
  print("members mailing adress:");
  for (var contact in contacts) {
    print("-${contact.email}");
  }
  print("------------------------------");

  //sort member level

  members.sort((a, b) => b.memberLevel.compareTo(a.memberLevel));
  print("member level high > low:");
  printMembers(members);

  //members group of same with title
  Map<String, List<ContactInformation>> sameTitleContacts = {};
  for (var member in members) {
    sameTitleContacts
        .putIfAbsent(member.title, () => [])
        .add(member.contactInformation);
  }

  print("Phone numbers of members with the same title");
  sameTitleContacts.forEach((title, contacts) {
    print("title: $title");
    for (var c in contacts) {
      print("-${c.phoneNumber}");
    }
  });
  print("Thats All");
}
