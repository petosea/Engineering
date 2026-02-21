import 'package:flutter/material.dart';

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