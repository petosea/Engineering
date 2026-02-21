import 'package:flutter/material.dart';
import 'user_data.dart'; // 引入 UserProfile 模型

class LicenseTab extends StatelessWidget {
  final UserProfile user;

  const LicenseTab({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0F4F8), // 浅灰蓝背景
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520), // 限制最大宽度，保证多端排版一致
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildMainInfoCard(), // 第一页：基本信息
                const SizedBox(height: 20),
                _buildValidityCard(), // 第二页：有效期与签发
                const SizedBox(height: 20),
                _buildRatingsCard(),  // 第三页：等级签注
                const SizedBox(height: 20),
                _buildRemarksAndRecordsCard(), // 第四页：备注与记录表
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 卡片 1: 核心信息页 (严格对齐 PDF 第一页)
  // ==========================================
  Widget _buildMainInfoCard() {
    return _buildBaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(), // 国徽与标题
          const SizedBox(height: 30),
          _buildFieldBlock("IV / V", "执照编号 / License No.", user.licenseNo, isHighlight: true),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 证件照
              Container(
                width: 105, height: 145,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.blueGrey.withOpacity(0.3), width: 1.5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person, size: 60, color: Colors.blueGrey[300]),
                    const SizedBox(height: 8),
                    Text("PHOTO", style: TextStyle(fontSize: 10, color: Colors.blueGrey[300], letterSpacing: 2)),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              // 右侧文字信息
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFieldBlock("II", "姓名 / Name", "${user.name}\nPILOT"),
                    const SizedBox(height: 12),
                    _buildFieldBlock("III", "性别 / Sex", "${user.gender} / ${user.gender == '男' ? 'Male' : 'Female'}"),
                    const SizedBox(height: 12),
                    _buildFieldBlock("XIV", "国籍 / Nationality", "${user.nationality} / CHINA"),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(height: 30, thickness: 1, color: Color(0xFFEEEEEE)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildFieldBlock("VI", "出生日期 / Date of Birth", user.birthDate)),
              Expanded(child: _buildFieldBlock("", "邮政编码 / Zip Code", user.zipCode)),
            ],
          ),
          const SizedBox(height: 15),
          _buildFieldBlock("XII", "地址 / Address", user.companyAddress),
        ],
      ),
    );
  }

  // ==========================================
  // 卡片 2: 有效期与签发页 (严格对齐 PDF 第二页)
  // ==========================================
  Widget _buildValidityCard() {
    // 动态计算 5 年有效期
    final issueDate = DateTime.now();
    final expireDate = DateTime(issueDate.year + 5, issueDate.month, issueDate.day);
    final issueStr = "${issueDate.year}-${issueDate.month.toString().padLeft(2, '0')}-${issueDate.day.toString().padLeft(2, '0')}";
    final expireStr = "${expireDate.year}-${expireDate.month.toString().padLeft(2, '0')}-${expireDate.day.toString().padLeft(2, '0')}";

    return _buildBaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle("IX 有效期 / Period of Validity"),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FBFF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.withOpacity(0.2)),
            ),
            child: Text(
              "授权本执照持有人自 $issueStr 至 $expireStr 日行使其权利。\nThe holder of this license is entitled to exercise the privileges of the license from $issueStr to $expireStr, both dates inclusive.",
              style: const TextStyle(fontSize: 13, height: 1.5, color: Colors.black87, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildFieldBlock("X", "签发日期 / Date of Issue", issueStr),
              _buildFieldBlock("XI", "更新日期 / Date of Reissue", issueStr),
            ],
          ),
          const SizedBox(height: 25),
          
          // 局长授权签发与盖章区域
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("局长授权签发\nFor the minister of CAAC", style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    // 模拟印章
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.red.withOpacity(0.6), width: 3),
                      ),
                      child: Center(
                        child: Text("CAAC\n民航局", textAlign: TextAlign.center, style: TextStyle(color: Colors.red.withOpacity(0.6), fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text("签发单位盖章\nStamp of Issuing Authority", style: TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFieldBlock("VII", "持照人签字 / Signature", ""),
                    const SizedBox(height: 5),
                    // 模拟手写签名横线
                    Container(
                      height: 40,
                      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black87, width: 1.5))),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(user.name, style: const TextStyle(fontFamily: 'Cursive', fontSize: 24, fontStyle: FontStyle.italic)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 40, thickness: 1, color: Color(0xFFEEEEEE)),
          _buildFieldBlock("VIII", "颁发条件 / Condition of Issuance", "本执照根据中国民用航空规章第61部的有关规定颁发。\nThe license is issued in accordance with the provisions of Part 61 of Chinese Civil Aviation Regulations as amended.", isSmall: true),
        ],
      ),
    );
  }

  // ==========================================
  // 卡片 3: 等级签注页 (严格对齐 PDF 第三页的商用和教员权利)
  // ==========================================
  Widget _buildRatingsCard() {
    return _buildBaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle("XII 等级 / Ratings"),
          const SizedBox(height: 20),
          
          // 1. 航线运输等级
          _buildRatingCategory("航线运输驾驶员 / Airline Transport Pilot", [
            _buildRatingDetail("飞机 / Airplane", "多发陆地 / Multiengine Land", ["A-320", "A-350", "A-330"]),
          ]),
          const Divider(height: 30),

          // 2. 商用权利等级
          _buildRatingCategory("商用权利 / Commercial Privileges", [
            _buildRatingDetail("飞机 / Airplane", "多发陆地 / Multiengine Land", ["C-919(仅限副驾驶)"]),
          ]),
          const Divider(height: 30),

          // 3. 教员等级
          _buildRatingCategory("型别飞行教员 / Type Rating Instructor", [
            _buildRatingDetail("", "", ["A-320(C)"]),
          ]),
        ],
      ),
    );
  }

  // ==========================================
  // 卡片 4: 备注与记录页 (引入真正的 DataTable 签注表)
  // ==========================================
  Widget _buildRemarksAndRecordsCard() {
    return _buildBaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle("XIII 备注 / Remarks"),
          const SizedBox(height: 15),
          _buildRemarkItem("1", "英语语言能力5级,有效期至2025年10月06日\nEnglish Language proficiency Level 5 valid until 6 Oct 2025"),
          _buildRemarkItem("2", "汉语语言能力6级\nChinese Language proficiency Level 6"),
          _buildRemarkItem("3", "无线电通讯资格\nRadio Telephony Operation Authorized"),
          
          const SizedBox(height: 40),
          
          _buildSectionTitle("记录页 / Record Pages", icon: Icons.history_edu),
          const SizedBox(height: 15),
          
          // 真正的签注表格
          SingleChildScrollView(
            scrollDirection: Axis.horizontal, // 允许表格横向滑动防溢出
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(Colors.blueGrey[50]),
              columnSpacing: 20,
              dataRowMinHeight: 40,
              dataRowMaxHeight: 45,
              headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A237E), fontSize: 12),
              columns: const [
                DataColumn(label: Text('检查日期\nDate')),
                DataColumn(label: Text('检查类型\nType')),
                DataColumn(label: Text('航空器型号\nAircraft')),
                DataColumn(label: Text('考试员签字\nSign')),
              ],
              rows: const [
                DataRow(cells: [
                  DataCell(Text('2021-09-30')), DataCell(Text('PIC')), DataCell(Text('A-320/A-330')), DataCell(Icon(Icons.edit, size: 14, color: Colors.grey)),
                ]),
                DataRow(cells: [
                  DataCell(Text('2021-09-30')), DataCell(Text('PIC')), DataCell(Text('A350')), DataCell(Icon(Icons.edit, size: 14, color: Colors.grey)),
                ]),
                DataRow(cells: [
                  DataCell(Text('2021-09-30')), DataCell(Text('CP')), DataCell(Text('C919')), DataCell(Icon(Icons.edit, size: 14, color: Colors.grey)),
                ]),
                DataRow(cells: [
                  DataCell(Text('2024-09-30')), DataCell(Text('PC-CAT III')), DataCell(Text('A-320/A-350')), DataCell(Icon(Icons.edit, size: 14, color: Colors.grey)),
                ]),
              ],
            ),
          )
        ],
      ),
    );
  }

  // --- 底层 UI 封装工具 ---

  Widget _buildBaseCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 15, offset: const Offset(0, 5))
        ],
      ),
      child: Padding(padding: const EdgeInsets.all(24), child: child),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          const Text("中华人民共和国\nPeople's Republic of China", textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 2)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.5)),
            child: Text(user.licenseType.contains("ATP") ? "航线运输驾驶员执照\nAirline Transport Pilot License" : "商用驾驶员执照\nCommercial Pilot License", textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, height: 1.4))
          ),
        ],
      ),
    );
  }

  Widget _buildFieldBlock(String index, String title, String content, {bool isHighlight = false, bool isSmall = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            if (index.isNotEmpty) Text("$index  ", style: TextStyle(fontSize: 10, color: Colors.blueGrey[400], fontWeight: FontWeight.bold)),
            Text(title, style: TextStyle(fontSize: 10, color: Colors.blueGrey[400])),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          content, 
          style: TextStyle(
            fontSize: isSmall ? 12 : (isHighlight ? 18 : 14), 
            fontWeight: isHighlight ? FontWeight.w900 : FontWeight.bold, 
            color: isHighlight ? const Color(0xFF1A237E) : Colors.black87,
            height: 1.4
          )
        ),
      ],
    );
  }

  // 构造带有层级的 Rating 块
  Widget _buildRatingCategory(String categoryTitle, List<Widget> details) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(categoryTitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Color(0xFF1A237E))),
        const SizedBox(height: 10),
        ...details,
      ],
    );
  }

  Widget _buildRatingDetail(String cls, String category, List<String> models) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (cls.isNotEmpty) Text(cls, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          if (category.isNotEmpty) Text(category, style: TextStyle(fontSize: 12, color: Colors.blueGrey[600])),
          if (models.isNotEmpty) ...[
            const SizedBox(height: 6),
            Wrap(
              spacing: 8, runSpacing: 6,
              children: models.map((m) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.blueGrey[50], border: Border.all(color: Colors.blueGrey[200]!), borderRadius: BorderRadius.circular(4)),
                child: Text(m, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              )).toList(),
            )
          ]
        ],
      ),
    );
  }

  Widget _buildRemarkItem(String index, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$index ", style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Color(0xFF1A237E))),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, height: 1.4))),
        ],
      ),
    );
  }
  
  Widget _buildSectionTitle(String title, {IconData icon = Icons.bookmark}) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF1A237E)),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Color(0xFF1A237E))),
      ],
    );
  }
}