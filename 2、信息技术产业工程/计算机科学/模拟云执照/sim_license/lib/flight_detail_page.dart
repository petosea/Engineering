import 'package:flutter/material.dart';

class FlightDetailPage extends StatelessWidget {
  final String flightNo;
  final String route;
  
  // 构造函数：接收从上一页传来的航班号和航线
  const FlightDetailPage({
    super.key, 
    required this.flightNo, 
    required this.route
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text("$flightNo 任务详情"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. 航班状态卡片
            _buildStatusCard(),
            const SizedBox(height: 20),
            
            // 2. 核心数据 (油量/业载)
            const Text("载重与平衡 / LOAD SHEET", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildInfoTile(Icons.local_gas_station, "Block Fuel", "12,500 kg", Colors.blue),
                const SizedBox(width: 10),
                _buildInfoTile(Icons.people, "Passengers", "168 / 180", Colors.orange),
              ],
            ),
            Row(
              children: [
                _buildInfoTile(Icons.scale, "ZFW", "62,400 kg", Colors.grey),
                const SizedBox(width: 10),
                _buildInfoTile(Icons.speed, "Cost Index", "30", Colors.grey),
              ],
            ),

            const SizedBox(height: 20),

            // 3. 气象报文 (模拟终端样式)
            const Text("机场气象 / METAR", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF212121), // 终端黑
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "ZBAA 240800Z 18004MPS 9999 FEW040 28/18 Q1012 NOSIG",
                    style: TextStyle(fontFamily: 'Courier', color: Colors.greenAccent, fontSize: 14),
                  ),
                  Divider(color: Colors.grey),
                  Text(
                    "ZUUU 240800Z 35002MPS 8000 -RA OVC030 22/20 Q1008 RESHRA",
                    style: TextStyle(fontFamily: 'Courier', color: Colors.greenAccent, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 4. 底部操作按钮
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("已确认放行！SimBrief 数据已同步。"))
                  );
                },
                icon: const Icon(Icons.check_circle),
                label: const Text("签派放行 / DISPATCH"),
                style: FilledButton.styleFrom(backgroundColor: Colors.green[700]),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Card(
      elevation: 4,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(flightNo, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.green[100], borderRadius: BorderRadius.circular(4)),
                  child: const Text("SCHEDULED", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                )
              ],
            ),
            const Divider(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("STD (预计起飞)", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 4),
                    const Text("08:30", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    Text(route.split("->")[0].trim(), style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Icon(Icons.flight_takeoff, color: Colors.grey, size: 30),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text("STA (预计到达)", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 4),
                    const Text("11:45", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    Text(route.split("->")[1].trim(), style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value, Color color) {
    return Expanded(
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}