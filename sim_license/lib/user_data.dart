// lib/user_data.dart

class UserProfile {
  final String name;           // 姓名
  final String gender;         // 性别
  final String nationality;    // 国籍
  final String birthDate;      // 出生日期
  final String airline;        // 航司
  final String companyAddress; // 自动生成的地址
  final String zipCode;        // 自动生成的邮编
  final String licenseType;    // 初始执照类型 (CPL)

  UserProfile({
    required this.name,
    required this.gender,
    required this.nationality,
    required this.birthDate,
    required this.airline,
    required this.companyAddress,
    required this.zipCode,
    this.licenseType = "商用驾驶员执照 (CPL)",
  });
}