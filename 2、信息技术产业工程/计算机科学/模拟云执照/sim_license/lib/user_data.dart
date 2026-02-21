// 文件名: lib/user_data.dart

// 1. 航司与地址数据库模型 (包含局方地区代码，用于生成执照号)
class AirlineInfo {
  final String name;
  final String address;
  final String zipCode;
  final String regionCode; // 局方地区代码 (决定执照前两位)

  AirlineInfo(this.name, this.address, this.zipCode, this.regionCode);
}

// 预设的国内主要航司数据
final List<AirlineInfo> airlineDatabase = [
  AirlineInfo("中国国际航空 (Air China)", "北京市顺义区天竺空港工业区", "101312", "11"), // 华北局
  AirlineInfo("中国东方航空 (China Eastern)", "上海市长宁区虹桥国际机场", "200335", "31"), // 华东局
  AirlineInfo("中国南方航空 (China Southern)", "广东省广州市白云国际机场", "510470", "44"), // 中南局
  AirlineInfo("四川航空 (Sichuan Airlines)", "四川省成都市双流国际机场", "610202", "51"), // 西南局
  AirlineInfo("天骄航空 (Genghis Khan Airlines)", "内蒙古呼和浩特市白塔国际机场", "010070", "15"), // 华北局(内蒙)
];

// 2. 用户个人信息模型
class UserProfile {
  final String name;           // 姓名
  final String gender;         // 性别
  final String nationality;    // 国籍
  final String birthDate;      // 出生日期
  final String airline;        // 航司
  final String companyAddress; // 自动生成的地址
  final String zipCode;        // 自动生成的邮编
  final String licenseType;    // 初始执照类型 (CPL)
  final String licenseNo;      // ✨ 新增：执照编号

  UserProfile({
    required this.name,
    required this.gender,
    required this.nationality,
    required this.birthDate,
    required this.airline,
    required this.companyAddress,
    required this.zipCode,
    this.licenseType = "商用驾驶员 (CPL)",
    required this.licenseNo,   // 必填的执照号
  });
}