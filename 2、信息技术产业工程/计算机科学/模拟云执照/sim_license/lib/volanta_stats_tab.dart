import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'flight_record.dart'; // 引入刚才新建的模型

class VolantaStatsTab extends StatefulWidget {
  const VolantaStatsTab({super.key});

  @override
  State<VolantaStatsTab> createState() => _VolantaStatsTabState();
}

class _VolantaStatsTabState extends State<VolantaStatsTab> {
  List<FlightRecord> _flightLogs = [];
  bool _isLoading = false;

  Future<void> _importCsv() async {
    setState(() => _isLoading = true);

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
        withData: true, 
      );

      if (result != null) {
        String csvContent = "";
        
        if (result.files.first.bytes != null) {
          csvContent = utf8.decode(result.files.first.bytes!); 
        } else if (result.files.first.path != null) {
          final file = File(result.files.first.path!);
          csvContent = await file.readAsString();
        }

        List<List<dynamic>> rows = const CsvToListConverter().convert(csvContent, eol: '\n');
        List<FlightRecord> newLogs = [];

        for (int i = 1; i < rows.length; i++) {
          if (rows[i].length >= 5) {
            newLogs.add(FlightRecord.fromCsvRow(rows[i]));
          }
        }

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
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2C3E50)),
              )
            ],
          ),
        ),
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
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.flight, color: Colors.blueAccent),
            ),
            const SizedBox(width: 16),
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(log.flightTime, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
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