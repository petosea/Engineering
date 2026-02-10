// lib/flight_record.dart

class FlightRecord {
  final String date;
  final String origin;
  final String destination;
  final String aircraft;
  final String flightTime;
  final String landingRate; // 着陆率 (G值/fpm)

  FlightRecord({
    required this.date,
    required this.origin,
    required this.destination,
    required this.aircraft,
    required this.flightTime,
    required this.landingRate,
  });

  // 工厂方法：从 CSV 的一行数据生产一个对象
  // 假设 CSV 顺序: Date, Origin, Dest, Aircraft, FlightTime, LandingRate
  // 你可能需要根据 Volanta 实际导出的列顺序调整这里的 index (0, 1, 2...)
  factory FlightRecord.fromCsvRow(List<dynamic> row) {
    return FlightRecord(
      date: row[0].toString(),        // 第1列
      origin: row[1].toString(),      // 第2列
      destination: row[2].toString(), // 第3列
      aircraft: row[3].toString(),    // 第4列
      flightTime: row[4].toString(),  // 第5列
      landingRate: row.length > 5 ? row[5].toString() : "N/A", // 第6列
    );
  }
}