import 'package:neon_acedemy_member/model/members.dart';
import 'package:neon_acedemy_member/model/contact_information.dart';

void main() {
  // Üye listesi oluştur
  final members = [
    NeonAcademyMember(
      fullName: "Veysel Uğurlu",
      title: "Engineer",
      horoscope: "Bull",
      memberLevel: "A1",
      homeTown: "İstanbul",
      age: 23,
      contactInformation: ContactInformation(
        phoneNumber: "0541 8435 6378",
        email: "veysel@gmail.com",
      ),
    ),
    NeonAcademyMember(
      fullName: "Ayşe Yılmaz",
      title: "Designer",
      horoscope: "Gemini",
      memberLevel: "A2",
      homeTown: "Ankara",
      age: 25,
      contactInformation: ContactInformation(
        phoneNumber: "0555 123 4567",
        email: "ayse@gmail.com",
      ),
    ),
  ];

  // Console'a bastır
  for (var member in members) {
    print("Full Name: ${member.fullName}");
    print("Title: ${member.title}");
    print("Horoscope: ${member.horoscope}");
    print("Member Level: ${member.memberLevel}");
    print("Home Town: ${member.homeTown}");
    print("Age: ${member.age}");
    print("Phone: ${member.contactInformation.phoneNumber}");
    print("Email: ${member.contactInformation.email}");
    print("-------------------------------");
  }
}
