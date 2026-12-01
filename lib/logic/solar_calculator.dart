import '../models/appliance.dart';

// The result of one calculation, shown in the result cards.
class SolarResult {
  final double dailyWh; // energy used per day
  final double peakWatts; // everything on at the same time
  final double panelPowerNeeded; // W of panels needed
  final int panelCount;
  final int panelRating; // W of one panel
  final double batteryAh; // Ah needed
  final int batteryCount;
  final int batteryUnitAh; // Ah of one battery
  final int voltage;
  final bool isLithium;
  final double inverterWattsNeeded;
  final double inverterKva;

  const SolarResult({
    required this.dailyWh,
    required this.peakWatts,
    required this.panelPowerNeeded,
    required this.panelCount,
    required this.panelRating,
    required this.batteryAh,
    required this.batteryCount,
    required this.batteryUnitAh,
    required this.voltage,
    required this.isLithium,
    required this.inverterWattsNeeded,
    required this.inverterKva,
  });
}

// All the math of the app. No UI code here,
// so the formulas can be tested and changed on their own.
class SolarCalculator {
  // Panels lose about 20% to dust, heat and wires
  static const double systemEfficiency = 0.8;

  // Add 25% so the inverter never works at its maximum
  static const double inverterSafetyFactor = 1.25;

  // Inverter sizes you can buy, in kVA
  static const List<double> standardInverterSizesKva = [1, 2, 3, 5, 8, 10];

  // Step 1: energy per day (Wh) = sum of watts × hours × quantity
  static double dailyEnergyWh(List<Appliance> appliances) {
    double total = 0;
    for (final appliance in appliances) {
      total += appliance.dailyWh;
    }
    return total;
  }

  // Power if everything is on at the same time (W)
  static double peakLoadWatts(List<Appliance> appliances) {
    double total = 0;
    for (final appliance in appliances) {
      total += appliance.totalWatts;
    }
    return total;
  }

  // Step 2: panel power needed (W) = daily Wh ÷ (sun hours × 0.8)
  static double panelPowerNeeded(double dailyWh, double sunHours) {
    return dailyWh / (sunHours * systemEfficiency);
  }

  // Step 3: number of panels, rounded UP (you can't buy half a panel)
  static int numberOfPanels(double panelPower, int panelRating) {
    return (panelPower / panelRating).ceil();
  }

  // How much of the battery can be used safely
  static double usableBatteryPart(bool isLithium) {
    return isLithium ? 0.9 : 0.5;
  }

  // Step 4: battery size (Wh) = daily Wh × backup days ÷ usable part
  static double batteryWh(double dailyWh, int backupDays, bool isLithium) {
    return dailyWh * backupDays / usableBatteryPart(isLithium);
  }

  // Step 5: batteries are sold in Ah, so Ah = Wh ÷ voltage
  static double batteryAh(double batteryWh, int voltage) {
    return batteryWh / voltage;
  }

  // Size of one battery we recommend
  static int batteryUnitAh(bool isLithium) {
    return isLithium ? 100 : 200;
  }

  // Step 6: inverter = peak watts × 1.25, then the next standard size
  static double inverterWattsNeeded(double peakWatts) {
    return peakWatts * inverterSafetyFactor;
  }

  static double inverterSizeKva(double wattsNeeded) {
    final kvaNeeded = wattsNeeded / 1000; // 1 kVA is about 1000 W
    for (final size in standardInverterSizesKva) {
      if (size >= kvaNeeded) return size;
    }
    return kvaNeeded.ceilToDouble();
  }

  // Runs all the steps and returns the full result
  static SolarResult calculate({
    required List<Appliance> appliances,
    required double sunHours,
    required bool isLithium,
    required int voltage,
    required int panelRating,
    required int backupDays,
  }) {
    final daily = dailyEnergyWh(appliances);
    final peak = peakLoadWatts(appliances);

    final panelPower = panelPowerNeeded(daily, sunHours);

    final ah = batteryAh(batteryWh(daily, backupDays, isLithium), voltage);
    final unitAh = batteryUnitAh(isLithium);

    final inverterWatts = inverterWattsNeeded(peak);

    return SolarResult(
      dailyWh: daily,
      peakWatts: peak,
      panelPowerNeeded: panelPower,
      panelCount: numberOfPanels(panelPower, panelRating),
      panelRating: panelRating,
      batteryAh: ah,
      batteryCount: (ah / unitAh).ceil(),
      batteryUnitAh: unitAh,
      voltage: voltage,
      isLithium: isLithium,
      inverterWattsNeeded: inverterWatts,
      inverterKva: inverterSizeKva(inverterWatts),
    );
  }
}
