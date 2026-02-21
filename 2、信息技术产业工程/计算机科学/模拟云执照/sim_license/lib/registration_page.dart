// 文件名: lib/registration_page.dart
import 'package:flutter/material.dart';
import 'dart:math';
import 'user_data.dart'; 
import 'main.dart';      

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  
  // 控制器
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  
  // 默认值
  String _gender = "男";
  final String _nationality = "中国 / CHINA";
  AirlineInfo? _selectedAirline; // 变成了对象，方便提取地址和地区码
  
  // 📸 模拟相片上传状态
  bool _hasUploadedPhoto = false;

  // 📅 选择日期工具
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1950, 1, 1),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}";
      });
    }
  }

  // ⚙️ 核心算法：生成执照编号
  String _generateLicenseNumber(AirlineInfo airline) {
    // 规则：地区代码(2位) + 校验位(1位) + 随机流水号(5位)
    String prefix = airline.regionCode; 
    String checksum = "0"; // 默认商照标识
    String randomSuffix = (Random().nextInt(90000) + 10000).toString(); // 5位随机数
    return "$prefix$checksum$randomSuffix";
  }

  // 🚀 提交档案
  void _submitRegistration() {
    if (_formKey.currentState!.validate() && _selectedAirline != null) {
      // 1. 调用算法生成专属执照号
      String newLicenseNo = _generateLicenseNumber(_selectedAirline!);
      
      // 2. 打包数据
      final newUser = UserProfile(
        name: _nameController.text,
        gender: _gender,
        nationality: _nationality,
        birthDate: _dobController.text,
        airline: _selectedAirline!.name,
        companyAddress: _selectedAirline!.address,
        zipCode: _selectedAirline!.zipCode,
        licenseNo: newLicenseNo, // ✨ 存入执照号
      );

      // 3. 跳转到主页
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => MainHomePage(
            userProfile: newUser, 
            isFirstRun: true
          )
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("请填写完整信息并搜索选择入职航司")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("新飞注册 / Cadet Registration")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📸 照片上传区域
              Center(
                child: GestureDetector(
                  onTap: () {
                    setState(() => _hasUploadedPhoto = true);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("已模拟上传证件照")));
                  },
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue[50],
                    child: _hasUploadedPhoto 
                        ? const Icon(Icons.check_circle, size: 50, color: Colors.green)
                        : const Icon(Icons.add_a_photo, size: 40, color: Colors.blueAccent),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // 📝 姓名
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "姓名 / Full Name", border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
                validator: (v) => v!.isEmpty ? "请输入姓名" : null,
              ),
              const SizedBox(height: 20),

              // 📝 性别 & 国籍
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _gender,
                      decoration: const InputDecoration(labelText: "性别", border: OutlineInputBorder()),
                      items: ["男", "女"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                      onChanged: (v) => setState(() => _gender = v!),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: TextFormField(
                      initialValue: _nationality,
                      decoration: const InputDecoration(labelText: "国籍", border: OutlineInputBorder()),
                      readOnly: true, 
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 📅 出生日期
              TextFormField(
                controller: _dobController,
                readOnly: true,
                onTap: () => _selectDate(context),
                decoration: const InputDecoration(
                  labelText: "出生日期 / D.O.B", 
                  border: OutlineInputBorder(), 
                  prefixIcon: Icon(Icons.calendar_today),
                  suffixIcon: Icon(Icons.arrow_drop_down)
                ),
                validator: (v) => v!.isEmpty ? "请选择日期" : null,
              ),
              const SizedBox(height: 20),

              // 🏢 航司自动补全搜索框
              const Text("签约航空公司 / Airline", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 8),
              Autocomplete<AirlineInfo>(
                displayStringForOption: (AirlineInfo option) => option.name,
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<AirlineInfo>.empty();
                  }
                  // 模糊匹配：输入"川"就能搜出四川航空
                  return airlineDatabase.where((AirlineInfo airline) {
                    return airline.name.toLowerCase().contains(textEditingValue.text.toLowerCase());
                  });
                },
                onSelected: (AirlineInfo selection) {
                  setState(() => _selectedAirline = selection);
                },
                fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                  return TextFormField(
                    controller: textEditingController,
                    focusNode: focusNode,
                    decoration: InputDecoration(
                      hintText: "输入航司名称搜索 (如: 四川, 东方)",
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.airlines),
                      suffixIcon: _selectedAirline != null ? const Icon(Icons.check, color: Colors.green) : const Icon(Icons.search),
                    ),
                    validator: (v) => _selectedAirline == null ? "请搜索并选中正确的航司" : null,
                  );
                },
              ),

              // 📍 动态显示绑定的地址信息
              if (_selectedAirline != null) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("📍 自动绑定基地: ${_selectedAirline!.address}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text("📮 邮政编码: ${_selectedAirline!.zipCode}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                )
              ],

              const SizedBox(height: 40),
              
              // 🚀 提交按钮
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _submitRegistration, 
                  child: const Text("生成执照并入职", style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}