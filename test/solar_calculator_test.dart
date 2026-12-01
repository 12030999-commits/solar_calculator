import 'package:flutter_test/flutter_test.dart';

import 'package:solar_calculator/logic/solar_calculator.dart';
import 'package:solar_calculator/models/appliance.dart';

// Checks the math with the apartment example from the proposal.
void main() {
  const apartment = [
    Appliance(name: 'Refrigerator', watts: 150, hours: 10, quantity: 1),
    Appliance(name: 'LED light', watts: 10, hours: 6, quantity: 8),
    Appliance(name: 'TV', watts: 100, hours: 5, quantity: 1),
    Appliance(name: 'Wi-Fi router', watts: 12, hours: 24, quantity: 1),
    Appliance(name: 'Laptop', watts: 65, hours: 6, quantity: 1),
  ];

  test('daily energy is the sum of watts × hours × quantity', () {
    expect(SolarCalculator.dailyEnergyWh(apartment), 3158);
  });

  test('peak load is the sum of watts × quantity', () {
    expect(SolarCalculator.peakLoadWatts(apartment), 407);
  });

  test('apartment example gives 2 panels, 2 batteries and 1 kVA', () {
    final result = SolarCalculator.calculate(
      appliances: apartment,
      sunHours: 5,
      isLithium: true,
      voltage: 24,
      panelRating: 550,
      backupDays: 1,
    );

    expect(result.panelCount, 2);
    expect(result.batteryCount, 2);
    expect(result.inverterKva, 1);
  });

  test('panels are rounded up', () {
    // 551 W needed with 550 W panels -> 2 panels, not 1
    expect(SolarCalculator.numberOfPanels(551, 550), 2);
  });

  test('lead-acid needs a bigger battery than lithium', () {
    final lithium = SolarCalculator.batteryWh(1000, 1, true);
    final leadAcid = SolarCalculator.batteryWh(1000, 1, false);
    expect(leadAcid, greaterThan(lithium));
  });
}
