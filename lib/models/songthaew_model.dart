class SongthaewModel {
  final String plateNumber;
  final String routeNumber;
  final String startTerminal;
  final String endTerminal;
  final String color;
  final String status;
  final List<String> stops; // ဖြတ်သန်းမည့် ရပ်ကွက်များ

  SongthaewModel({
    required this.plateNumber,
    required this.routeNumber,
    required this.startTerminal,
    required this.endTerminal,
    this.color = 'မသိ',
    this.status = 'active',
    this.stops = const [],
  });

  // နောက်ပိုင်းအတွက် JSON အတွက် အထောက်အကူပြုနိုင်ပါတယ်
  factory SongthaewModel.fromJson(Map<String, dynamic> json) {
    return SongthaewModel(
      plateNumber: json['plate_number'] as String,
      routeNumber: json['route_number'] as String,
      startTerminal: json['start'] as String,
      endTerminal: json['end'] as String,
      color: json['color'] as String? ?? 'မသိ',
      status: json['status'] as String? ?? 'active',
      stops: List<String>.from(json['stops'] ?? []),
    );
  }
}
