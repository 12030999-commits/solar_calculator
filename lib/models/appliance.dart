class Appliance {
  final String name;
  final double watts;
  final double hours;
  final int quantity;

  const Appliance ({
  required this.name,
required this.watts,
required this.hours,
required this.quantity,
});
  double get dailyWh=> watts * hours *quantity;
  double get totalWatts => watts * quantity;
  }
  class AppliancePreset{
  final String name;
  final double watts;
  final double hours;
  const AppliancePreset(this.name,this.watts,this.hours);
}
const List<AppliancePreset>
appliancePresets =[
  AppliancePreset('Refrigerator', 150, 10),
AppliancePreset('LED light', 10, 6),
AppliancePreset('TV', 100, 5),
AppliancePreset('WiFi router', 12, 24),
AppliancePreset('Laptop', 65, 6),
AppliancePreset('Fan', 60, 8),
AppliancePreset('Washing machine', 500, 1),
AppliancePreset('Water Pump', 750, 1),
AppliancePreset('Phone Charger', 10, 3),
];