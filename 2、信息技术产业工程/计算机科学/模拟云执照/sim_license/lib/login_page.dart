import 'package:flutter/material.dart';
import 'main.dart';             // 引入主页 (用于登录跳转)
import 'registration_page.dart'; // 引入注册页 (用于注册跳转)

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() {
    // 模拟登录：直接跳转到主页 (不带参数，视为老用户)
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MainHomePage()),
    );
  }

  void _handleRegister() {
    // ✨ 跳转到注册页面 ✨
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegistrationPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Logo 区域
              const Icon(Icons.airplanemode_active, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 20),
              const Text(
                "SimPilot Cloud",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
              const Text(
                "飞行员云执照系统",
                style: TextStyle(fontSize: 16, color: Colors.grey, letterSpacing: 2),
              ),
              const SizedBox(height: 40),

              // 2. 登录卡片
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                margin: const EdgeInsets.symmetric(horizontal: 30),
                child: Container(
                  width: 400,
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      TextField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: "飞行员 ID / Email",
                          prefixIcon: Icon(Icons.person_outline),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: "密码 / Password",
                          prefixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton.icon(
                          onPressed: _handleLogin,
                          icon: const Icon(Icons.flight_takeoff),
                          label: const Text("登 录 / LOGIN", style: TextStyle(fontSize: 16)),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // ✨ 3. 新增：注册入口 ✨
                      // 以前这里是一行死文字，现在换成了可点击的按钮
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("还没有执照？", style: TextStyle(color: Colors.grey)),
                          TextButton(
                            onPressed: _handleRegister,
                            child: const Text("注册新飞行员档案", style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text("SimPilot v0.5.0 Beta", style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}