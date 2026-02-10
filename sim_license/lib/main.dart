import 'package:flutter/material.dart';
import 'flight_detail_page.dart';
import 'login_page.dart';           // 引入登录页
import 'flight_detail_page.dart';   // 引入航班详情页
import 'policy_page.dart';
import 'user_data.dart';
import 'registration_page.dart'; // 如果你需要从 login 跳转过去的话
import 'settings_page.dart';        // 引入设置页
import 'dart:convert'; // 用于解码文件内容
import 'dart:io';      // 用于文件操作
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'flight_record.dart'; // 引入刚才新建的模型

void main() {
  runApp(const SimPilotApp());
}

class SimPilotApp extends StatelessWidget {
  const SimPilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SimPilot Cloud License',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      // 启动时先进入登录页
      home: const LoginPage(),
    );
  }
}

// 主页：管理底部导航栏 + 顶部个人中心
// 主页：管理底部导航栏 + 顶部个人中心 + 数据初始化
class MainHomePage extends StatefulWidget {
  // 接收从注册页传来的数据
  final UserProfile? userProfile; 
  // 标记是否是首次运行（用于触发入职弹窗）
  final bool isFirstRun;

  const MainHomePage({
    super.key, 
    this.userProfile, 
    this.isFirstRun = false 
  });

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _currentIndex = 0; 
  late UserProfile _currentUser; // 本地持有的用户数据

  @override
  void initState() {
    super.initState();
    
    // 1. 初始化用户数据
    // 如果没有传数据进来（比如直接F5调试），给个默认的“测试账号”防止报错
    _currentUser = widget.userProfile ?? UserProfile(
      name: "Captain INTJ",
      gender: "男",
      nationality: "中国 / CHINA",
      birthDate: "2002-05-29",
      airline: "SimPilot Test Air",
      companyAddress: "Virtual Base, Chengdu",
      zipCode: "610000",
      licenseType: "航线运输驾驶员 (ATP)" // 老用户默认是 ATP
    );

    // 2. 检查是否需要弹窗 (首次入职欢迎仪式)
    if (widget.isFirstRun) {
      // addPostFrameCallback 确保页面构建完成后再执行弹窗，避免报错
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showWelcomeDialog();
      });
    }
  }

  // 获取页面列表 (使用 getter，因为需要访问 _currentUser)
  List<Widget> get _pages => [
    LicenseTab(user: _currentUser), // <--- 把动态数据传给执照页
    const VolantaStatsTab(),
    const RosterTab(),      
    const TrainingTab(), 
    const PolicyPage(),             // <--- 第五个页面：政策解读
  ];

  // 显示入职欢迎弹窗
  void _showWelcomeDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // 必须点按钮才能关
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.celebration, color: Colors.orange, size: 30),
              SizedBox(width: 10),
              Text("入职通知书"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("亲爱的 ${_currentUser.name} 学员：", style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text("祝贺你顺利从航校毕业！"),
              const SizedBox(height: 10),
              Text("根据你提交的签约信息，你已被 ${_currentUser.airline} 录用。"),
              const SizedBox(height: 10),
              const Text("局方已为你颁发【商用驾驶员执照 (CPL)】。"),
              const SizedBox(height: 10),
              const Text("你的当前职级：见习副驾驶 (Trainee)"),
              const Divider(),
              const Text("请前往【我的执照】页面查看详情，并开始你的飞行生涯！", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("接受任命 / Accept"),
            ),
          ],
        );
      },
    );
  }

  // 显示个人信息/设置弹窗
  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.account_circle, color: Colors.blueAccent),
              SizedBox(width: 10),
              Text("个人中心"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min, 
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileItem(Icons.person, "当前用户", _currentUser.name), // 动态名字
              _buildProfileItem(Icons.work, "所属航司", _currentUser.airline), // 动态航司
              _buildProfileItem(Icons.badge, "当前执照", _currentUser.licenseType),
              const Divider(),
              _buildProfileItem(Icons.info_outline, "软件版本", "v0.5.0 Beta"),
            ],
          ),
          actions: [
            // 设置按钮
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop(); 
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => const SettingsPage())
                );
              },
              icon: const Icon(Icons.settings, size: 16, color: Colors.grey),
              label: const Text("设置", style: TextStyle(color: Colors.grey)),
            ),
            // 退出登录按钮
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                // 返回登录页
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginPage())
                );
              },
              icon: const Icon(Icons.logout, size: 16),
              label: const Text("退出登录"),
              style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('SimPilot 飞行员生涯'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.blueAccent),
              ),
              tooltip: "个人信息",
              onPressed: _showProfileDialog,
            ),
          )
        ],
      ),
      // 这里使用 getter 获取页面
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index; 
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: '我的执照'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: '飞行统计'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: '排班计划'),
          BottomNavigationBarItem(icon: Icon(Icons.warning_amber), label: '复训监控'),
          BottomNavigationBarItem(icon: Icon(Icons.local_library), label: '政策解读'), // 第5个Tab
        ],
      ),
    );
  }
}

// ==========================================
// 模块 1: 个人执照信息 (Wrap 响应式布局版)
// ==========================================
// ==========================================
// 模块 1: 个人执照信息 (动态数据版)
// ==========================================
class LicenseTab extends StatelessWidget {
  // 接收从 MainHomePage 传下来的用户数据
  final UserProfile user;

  const LicenseTab({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            // 第一页：基本信息
            _buildLicenseCard(
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildFieldBlock("V", "执照编号 / License No.", "510XXXXX (Pending)"),
                const SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 90, height: 120,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Icon(Icons.person, size: 60, color: Colors.grey),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ✨ 使用 user.name
                          _buildFieldBlock("II", "姓名 / Name", "${user.name}\nPILOT"),
                          const SizedBox(height: 8),
                          // ✨ 使用 user.gender
                          _buildFieldBlock("III", "性别 / Sex", "${user.gender} / ${user.gender == '男' ? 'Male' : 'Female'}"),
                          const SizedBox(height: 8),
                          // ✨ 使用 user.nationality
                          _buildFieldBlock("XIV", "国籍 / Nationality", user.nationality),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                // ✨ 使用 user.birthDate
                _buildFieldBlock("VI", "出生日期 / Date of Birth", user.birthDate),
                const SizedBox(height: 15),
                // ✨ 使用自动生成的地址
                _buildFieldBlock("XII", "地址 / Address", user.companyAddress),
                const SizedBox(height: 5),
                // ✨ 使用自动生成的邮编
                _buildFieldBlock("", "邮政编码 / Zip Code", user.zipCode),
              ],
            ),

            // 第二页：有效期
            _buildLicenseCard(
              children: [
                _buildSectionTitle("有效期 / Validity"),
                const SizedBox(height: 10),
                // 动态生成一个 6 年后的有效期
                _buildFieldBlock("IX", "有效期 / Period of Validity", 
                  "${DateTime.now().toString().split(' ')[0]} 至 ${DateTime.now().year + 6}-09-30"),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildFieldBlock("X", "签发日期 / Issued", DateTime.now().toString().split(' ')[0]),
                    _buildFieldBlock("XI", "更新日期 / Reissued", DateTime.now().toString().split(' ')[0]),
                  ],
                ),
                const SizedBox(height: 20),
                _buildFieldBlock("VIII", "颁发条件 / Condition", "CCAR-61 部 / Part 61"),
              ],
            ),

            // 第三页：等级
            _buildLicenseCard(
              children: [
                _buildSectionTitle("XII 等级 / Ratings"),
                const SizedBox(height: 15),
                // ✨ 使用 user.licenseType (如果是注册进来的，这里就是 CPL)
                _buildRatingBlock(user.licenseType, "飞机 / 多发陆地", user.licenseType.contains("ATP") ? "A-320, A-330" : "无 / None"),
                const Divider(height: 20),
                _buildRatingBlock("仪表等级 (IR)", "飞机", "训练中 / In Training"),
                const SizedBox(height: 30),
                _buildSectionTitle("XIII 备注 / Remarks"),
                const SizedBox(height: 10),
                _buildRemarkItem("1", "英语语言能力4级 (Level 4)"),
                _buildRemarkItem("2", "汉语语言能力6级"),
              ],
            ),

            // 第四页：记录页 (保持不变，或显示空白)
            _buildLicenseCard(
              children: [
                _buildSectionTitle("记录页 / Record Pages"),
                const SizedBox(height: 10),
                const Text("暂无签注记录\nNo endorsement records yet.", style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- UI 组件封装 (保持不变) ---
  Widget _buildLicenseCard({required List<Widget> children}) {
    return Container(
      width: 380,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 5))
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
      ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.stars, size: 40, color: Color(0xFFC71585)),
          const SizedBox(height: 10),
          const Text("中华人民共和国", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2)),
          const Text("People's Republic of China", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),
            child: const Column(
              children: [
                Text("民用航空器驾驶员执照", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)), // 通用标题
                Text("Civil Aviation Pilot License", style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
              ],
            )
          ),
        ],
      ),
    );
  }

  Widget _buildFieldBlock(String index, String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (index.isNotEmpty)
          Text("$index  $title", style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold))
        else
          Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(content, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, height: 1.4)),
      ],
    );
  }

  Widget _buildRatingBlock(String title, String category, String models) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
        const SizedBox(height: 4),
        if (category.isNotEmpty) Text(category, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        if (models.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(models, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
        ]
      ],
    );
  }

  Widget _buildRemarkItem(String index, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$index. ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.only(left: 8),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: Colors.blueAccent, width: 4))
      ),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}

// ==========================================
// 模块 2: 飞行时长统计
// ==========================================
// ==========================================
// 模块 2: 飞行时长统计 (CSV 导入版)
// ==========================================
class VolantaStatsTab extends StatefulWidget {
  const VolantaStatsTab({super.key});

  @override
  State<VolantaStatsTab> createState() => _VolantaStatsTabState();
}

class _VolantaStatsTabState extends State<VolantaStatsTab> {
  // 用一个列表来存储飞行记录
  List<FlightRecord> _flightLogs = [];
  bool _isLoading = false;

  // 核心引擎：读取并解析 CSV
  Future<void> _importCsv() async {
    setState(() => _isLoading = true);

    try {
      // 1. 呼叫系统文件选择器
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
        withData: true, // Web端必须开启这个才能获取 bytes
      );

      if (result != null) {
        // 2. 获取文件内容
        // 兼容处理：Web端用 bytes, 桌面/手机端用 path
        String csvContent = "";
        
        if (result.files.first.bytes != null) {
          // Web 模式
          csvContent = utf8.decode(result.files.first.bytes!); 
        } else if (result.files.first.path != null) {
          // 本地模式 (Windows/Android)
          final file = File(result.files.first.path!);
          csvContent = await file.readAsString();
        }

        // 3. 解析 CSV
        // eol: '\n' 处理换行符
        List<List<dynamic>> rows = const CsvToListConverter().convert(csvContent, eol: '\n');

        // 4. 转换为对象列表
        List<FlightRecord> newLogs = [];
        // 从 i=1 开始循环，是为了跳过第一行表头(Header)
        for (int i = 1; i < rows.length; i++) {
          // 简单防错：确保这一行数据够长
          if (rows[i].length >= 5) {
            newLogs.add(FlightRecord.fromCsvRow(rows[i]));
          }
        }

        // 5. 更新 UI
        setState(() {
          _flightLogs = newLogs;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("成功导入 ${newLogs.length} 条飞行记录！"), backgroundColor: Colors.green),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("导入失败: $e"), backgroundColor: Colors.red),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 顶部操作栏
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Volanta 数据中心", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("已同步: ${_flightLogs.length} 个航段", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: _isLoading ? null : _importCsv,
                icon: _isLoading 
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) 
                    : const Icon(Icons.upload_file),
                label: Text(_isLoading ? "解析中..." : "导入 CSV"),
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2C3E50)), // Volanta 风格深蓝
              )
            ],
          ),
        ),
        
        // 列表区域
        Expanded(
          child: _flightLogs.isEmpty 
              ? _buildEmptyState() 
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _flightLogs.length,
                  itemBuilder: (context, index) {
                    final log = _flightLogs[index];
                    return _buildLogCard(log);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_off, size: 60, color: Colors.grey[300]),
          const SizedBox(height: 10),
          const Text("暂无飞行数据", style: TextStyle(color: Colors.grey, fontSize: 18)),
          const SizedBox(height: 5),
          const Text("请从 Volanta 导出 CSV 并导入", style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 20),
          // 模拟 CSV 格式提示
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(4)),
            child: const Text("支持格式: Date, Origin, Dest, Aircraft, Time, LandingRate", style: TextStyle(fontSize: 10, fontFamily: 'Courier')),
          )
        ],
      ),
    );
  }

  Widget _buildLogCard(FlightRecord log) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // 图标
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.flight, color: Colors.blueAccent),
            ),
            const SizedBox(width: 16),
            // 航线信息
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${log.origin} ➔ ${log.destination}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.airplanemode_active, size: 12, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(log.aircraft, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      const SizedBox(width: 10),
                      Icon(Icons.calendar_today, size: 12, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(log.date, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  )
                ],
              ),
            ),
            // 右侧数据
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(log.flightTime, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                // 根据着陆率变色
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: (int.tryParse(log.landingRate) ?? -200) > -200 ? Colors.green[100] : Colors.orange[100],
                    borderRadius: BorderRadius.circular(4)
                  ),
                  child: Text(
                    "${log.landingRate} fpm", 
                    style: TextStyle(
                      fontSize: 10, 
                      fontWeight: FontWeight.bold,
                      color: (int.tryParse(log.landingRate) ?? -200) > -200 ? Colors.green[800] : Colors.orange[800]
                    )
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 模块 3: 公司排班 (已修复括号问题)
// ==========================================
class RosterTab extends StatelessWidget {
  const RosterTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          color: Colors.white,
          elevation: 4,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("下个任务", style: TextStyle(color: Colors.grey)),
                Text("将在 18 小时后开始", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        // 传递 context
        _buildRosterItem(context, "1月24日", "08:00", "ZBAA -> ZUUU", "CA4102", "B738"),
        _buildRosterItem(context, "1月24日", "13:00", "ZUUU -> ZBAA", "CA4103", "B738"),
        _buildRosterItem(context, "1月26日", "09:30", "ZBAA -> RJTT", "CA925", "B77W"),
      ],
    );
  }

  Widget _buildRosterItem(BuildContext context, String date, String time, String route, String callsign, String plane) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      clipBehavior: Clip.antiAlias, 
      child: InkWell(
        onTap: () {
          // 跳转到详情页
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FlightDetailPage(
                flightNo: callsign, 
                route: route
              )
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Column(
                children: [
                  Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(time, style: const TextStyle(fontSize: 18, color: Colors.blueAccent)),
                ],
              ),
              const SizedBox(width: 20),
              Container(width: 1, height: 40, color: Colors.grey[300]),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(route, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange[100], 
                          borderRadius: BorderRadius.circular(4)
                        ),
                        child: Text(callsign, style: TextStyle(fontSize: 12, color: Colors.orange[900])),
                      ),
                      const SizedBox(width: 8),
                      Text(plane, style: const TextStyle(color: Colors.grey)),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
} 

// ==========================================
// 模块 4: 复训监控 (现在是独立的类了)
// ==========================================
class TrainingTab extends StatelessWidget {
  const TrainingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("资质有效期监控", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _buildProgressCard("熟练检查 (PC)", 0.8, "剩余 160 天", Colors.green),
        _buildProgressCard("仪表等级 (IPC)", 0.2, "剩余 20 天 (警告)", Colors.red),
        _buildProgressCard("90天起落 (3次)", 1.0, "当前有效", Colors.blue),
        const SizedBox(height: 20),
        const Card(
          color: Colors.amberAccent,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(Icons.warning, color: Colors.brown),
                SizedBox(width: 10),
                Expanded(child: Text("您的 IPC 等级即将过期，请在 2 月 15 日前完成模拟机复训！")),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildProgressCard(String title, double progress, String status, Color color) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              color: color,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            )
          ],
        ),
      ),
    );
  }
  
}