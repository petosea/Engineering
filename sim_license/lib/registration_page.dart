import 'package:flutter/material.dart';
import 'user_data.dart'; // 引入刚才的数据模型
import 'main.dart';      // 引入主页，以便跳转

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
  String _nationality = "中国 / CHINA";
  String? _selectedAirline; // 当前选中的航司

  // 航司与地址数据库 (模拟)
  final Map<String, Map<String, String>> _airlineDatabase = {
    "中国国际航空 (西南分公司)": {
      "addr": "成都市双流区两都大道国航西南分公司飞行部",
      "zip": "610200"
    },
    "中国东方航空 (四川分公司)": {
      "addr": "成都市天府国际机场东航基地",
      "zip": "610000"
    },
    "四川航空 (Sichuan Airlines)": {
      "addr": "成都市双流国际机场川航大厦",
      "zip": "610202"
    },
  };

  // 选择日期工具
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2002, 5, 29),
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}";
      });
    }
  }

  void _submitRegistration() {
    if (_formKey.currentState!.validate() && _selectedAirline != null) {
      // 1. 自动生成地址和邮编
      final airlineData = _airlineDatabase[_selectedAirline]!;
      
      // 2. 打包数据
      final newUser = UserProfile(
        name: _nameController.text,
        gender: _gender,
        nationality: _nationality,
        birthDate: _dobController.text,
        airline: _selectedAirline!,
        companyAddress: airlineData['addr']!,
        zipCode: airlineData['zip']!,
      );

      // 3. 跳转到主页，并传递数据，标记为首次登录 (isFirstRun: true)
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => MainHomePage(
            userProfile: newUser, 
            isFirstRun: true
          )
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("请填写完整信息并选择航司")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("新飞行员注册 / Register")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("欢迎加入民航大家庭", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Text("请完善您的个人档案以申领执照", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),

              // 姓名
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "姓名 / Full Name", border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
                validator: (v) => v!.isEmpty ? "请输入姓名" : null,
              ),
              const SizedBox(height: 20),

              // 性别 & 国籍 (一行两个)
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _gender,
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
                      readOnly: true, // 暂时锁死中国
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 出生日期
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

              // 航司选择 (核心逻辑)
              DropdownButtonFormField<String>(
                value: _selectedAirline,
                decoration: const InputDecoration(
                  labelText: "签约航空公司 / Airline", 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.airlines),
                  helperText: "系统将根据航司自动分配基地地址"
                ),
                items: _airlineDatabase.keys.map((String key) {
                  return DropdownMenuItem(value: key, child: Text(key, style: const TextStyle(fontSize: 14)));
                }).toList(),
                onChanged: (v) => setState(() => _selectedAirline = v),
                validator: (v) => v == null ? "请选择航司" : null,
              ),

              const SizedBox(height: 40),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _submitRegistration, 
                  child: const Text("提交档案并入职"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}