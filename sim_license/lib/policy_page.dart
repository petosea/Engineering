import 'package:flutter/material.dart';

class PolicyPage extends StatelessWidget {
  const PolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 使用 DefaultTabController 实现顶部标签切换
    return DefaultTabController(
      length: 2, // 两个核心板块
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          title: const Text("政策与法规中心"),
          backgroundColor: Colors.blueGrey[800],
          foregroundColor: Colors.white,
          // ⬇️ 核心板块切换栏
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            indicatorColor: Colors.orangeAccent,
            tabs: [
              Tab(icon: Icon(Icons.gavel), text: "法规原文库"),
              Tab(icon: Icon(Icons.school), text: "实操指南"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _RegulationsTab(), // 板块一：法规原文
            _GuidelinesTab(),  // 板块二：实操指南
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 板块一：法规原文 (Regulations Tab)
// ==========================================
class _RegulationsTab extends StatelessWidget {
  const _RegulationsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildDocCard(
          context,
          title: "CCAR-61 部 (R5)",
          subtitle: "民用航空器驾驶员和地面教员合格审定规则",
          date: "2018-08-31 修订",
          type: "部门规章",
          color: Colors.redAccent,
          content: """
核心摘要：
1. 规定了驾驶员执照（私照、商照、航线照）的申请条件、考试要求和权利限制。
2. 规定了飞行教员等级的申请与更新。
3. 明确了飞行经历记录的要求。
4. 规定了体检合格证的相关要求。

(此处为模拟原文展示，实际开发可链接至 PDF 文件)
          """,
        ),
        _buildDocCard(
          context,
          title: "AC-61-FS-2012-03R4",
          subtitle: "关于飞行人员执照有关问题的说明",
          date: "2012-06-13 下发",
          type: "咨询通告",
          color: Colors.blue,
          content: """
文件依据：
核心内容：
1. 规范了执照办理程序和标准。
2. 明确了执照记录页签注代码（如 PIC, CP, PC-PIC 等）的定义。
3. 规定了熟练检查（PC）的签注要求，特别是机长与副驾驶检查的区别。
4. 说明了商用执照升级航线执照的具体操作流程。
5. 明确了境外训练和考试的监管要求。
          """,
        ),
        _buildDocCard(
          context,
          title: "CCAR-121 部 (R7)",
          subtitle: "大型飞机公共航空运输承运人运行合格审定规则",
          date: "2021-03-15 修订",
          type: "运行规章",
          color: Colors.orange,
          content: "规定了航空公司的运行标准，包括机组排班限制、飞行时间限制、起飞着陆标准等。",
        ),
      ],
    );
  }

  Widget _buildDocCard(BuildContext context, {
    required String title, required String subtitle, required String date, 
    required String type, required Color color, required String content
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(title),
              content: SingleChildScrollView(child: Text(content)),
              actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("关闭"))],
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
                child: Text(type, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 8),
                    Text(date, style: TextStyle(color: Colors.grey[400], fontSize: 10)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 板块二：实操指南 (Guidelines Tab)
// ==========================================
class _GuidelinesTab extends StatelessWidget {
  const _GuidelinesTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 1. 公司等级升级说明
        _buildExpansionGuide(
          icon: Icons.stairs,
          color: Colors.purple,
          title: "1. 职级与晋升体系",
          subtitle: "SimPilot 模拟航司内部职级说明",
          children: [
            _buildStepItem("学员 (Trainee)", "初始职级", "完成注册并获得 CPL。"),
            _buildStepItem("见习副驾驶 (F1)", "累积 50 小时", "需完成本场起落训练 (3次)。"),
            _buildStepItem("副驾驶 (F2)", "累积 200 小时", "需通过副驾驶熟练检查 (PC-CP)。"),
            _buildStepItem("机长 (Captain)", "累积 1500 小时", "需持有 ATPL 并通过机长熟练检查 (PC-PIC)。"),
            _buildStepItem("教员 (Instructor)", "特聘", "需持有教员等级 (Instructor Rating)。"),
          ],
        ),

        // 2. 执照升级说明 (CPL -> ATPL)
        _buildExpansionGuide(
          icon: Icons.upgrade,
          color: Colors.blue,
          title: "2. 执照升级说明 (商照 ➔ 航线)",
          subtitle: "依据 AC-61-FS-2012-03R4 第 4.4.2 条",
          children: [
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "根据咨询通告规定：\n\n"
                "1. 符合要求直接颁发：\n如飞行经历满足 CCAR-61 部要求，可直接颁发航线运输驾驶员执照。\n\n"
                "2. 经历不足时的过渡：\n如果通过了 ATPL 理论和实践考试，但机长经历时间不足：\n"
                "• 在商用执照上签注 'PIC'。\n"
                "• 备注栏注明 '升级' (Upgrade)。\n"
                "• 之后作为副驾驶，在监视下履行机长职责，积累时间。\n\n"
                "3. 完成升级：\n当下一次熟练检查前满足时间要求，或通过机长熟练检查后，可正式换发 ATPL。",
                style: TextStyle(height: 1.5, fontSize: 13),
              ),
            )
          ],
        ),

        // 3. 签注说明 (机型)
        _buildExpansionGuide(
          icon: Icons.airplanemode_active,
          color: Colors.green,
          title: "3. 机型签注说明",
          subtitle: "型别等级 (Type Rating) 的获取",
          children: [
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "依据 AC-61-FS-2012-03R4 第 4.4.3 条：\n\n"
                "• 熟练检查应针对执照上的某一个等级进行。\n"
                "• 同一型别下只需使用一种机型：\n"
                "  例如 B-737 型别等级，可使用 B-737-300 或 B-737-800 进行检查，签注覆盖全系列。\n"
                "• 混飞要求：\n"
                "  对于混飞同一等级下多种机型的，需建立轮替训练机制。",
                style: TextStyle(height: 1.5, fontSize: 13),
              ),
            )
          ],
        ),

        // 4. 额外签注说明 (仪表/语言)
        _buildExpansionGuide(
          icon: Icons.add_moderator,
          color: Colors.orange,
          title: "4. 额外签注 (CAT II/III & 语言)",
          subtitle: "二类/三类盲降与英语等级",
          children: [
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "仪表运行等级：\n"
                "• 完成训练并通过 II 类仪表实践考试 ➔ 签注 'Cat II'。\n"
                "• 完成训练并通过 III 类仪表实践考试 ➔ 签注 'Cat III'。\n"
                "• 复训签注：分别为 'PC-Cat II' 和 'PC-Cat III'。\n\n"
                "语言等级：\n"
                "• 需通过民航局组织的 ICAO 英语考试。\n"
                "• 4 级有效期 3 年，5 级有效期 6 年，6 级终身有效。\n"
                "• 签注于执照 '备注 (Remarks)' 栏。",
                style: TextStyle(height: 1.5, fontSize: 13),
              ),
            )
          ],
        ),

        // 5. 复训说明
        _buildExpansionGuide(
          icon: Icons.update,
          color: Colors.redAccent,
          title: "5. 复训与熟练检查 (PC)",
          subtitle: "保持执照有效性的关键",
          children: [
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "依据 AC-61-FS-2012-03R4 第 4.4.1 条：\n\n"
                "1. 通过标准：\n"
                "• 通过机长熟练检查 ➔ 签注 'PC-PIC' (具备机长资格)。\n"
                "• 通过副驾驶熟练检查 ➔ 签注 'PC-CP' (具备副驾驶资格)。\n\n"
                "2. 相互替代性：\n"
                "• 机长和副驾驶熟练检查【不可】相互替代。\n\n"
                "3. 失败后果：\n"
                "• 未通过熟练检查的，不得担任机组成员，执照不予签注。",
                style: TextStyle(height: 1.5, fontSize: 13),
              ),
            )
          ],
        ),
      ],
    );
  }

  // --- UI 组件封装 ---
  
  Widget _buildExpansionGuide({
    required IconData icon, required Color color, 
    required String title, required String subtitle, 
    required List<Widget> children
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        children: children,
      ),
    );
  }

  Widget _buildStepItem(String title, String condition, String desc) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(4)),
                child: Text(condition, style: const TextStyle(fontSize: 10, color: Colors.blue)),
              ),
            ],
          ),
          const SizedBox(width: 15),
          Expanded(child: Text(desc, style: const TextStyle(fontSize: 12, color: Colors.black87, height: 1.4))),
        ],
      ),
    );
  }
}