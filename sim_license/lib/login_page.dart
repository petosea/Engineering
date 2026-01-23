import 'package:flutter/material.dart';
import 'main.dart'; // 引入主页，因为我们要跳转过去

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 这里用来获取用户输入的内容
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() {
    // 模拟登录逻辑：目前只要点了按钮就直接进
    // 以后我们可以在这里加：if (password == "123456") ...
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MainHomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 背景色：模拟高空蓝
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
                margin: const EdgeInsets.symmetric(horizontal: 30), // 限制宽度，防止Web端太宽
                child: Container(
                  width: 400, // 在Web端固定宽度，比较好看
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
                        obscureText: true, // 隐藏密码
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
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text("如果是首次使用，请联系 CAAC 管理员注册", style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}