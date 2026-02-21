import 'package:flutter/material.dart';
import 'flight_detail_page.dart';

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