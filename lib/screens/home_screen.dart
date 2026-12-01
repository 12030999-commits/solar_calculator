import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../logic/solar_calculator.dart';
import '../models/appliance.dart';
import '../utils/format.dart';
import '../widgets/appliance_form.dart';
import '../widgets/appliance_tile.dart';
import '../widgets/result_card.dart';
import '../widgets/section_card.dart';
import '../widgets/settings_card.dart';

// The only screen of the app.
// It is a StatefulWidget because the data on it changes:
// appliances, settings and results. setState() rebuilds the screen.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // No database: the appliances are kept in this list while the app is open.
  final List<Appliance> _appliances = [];

  // Settings with their default values
  double _sunHours = 5;
  bool _isLithium = true;
  int _voltage = 24;
  int _panelRating = 550;
  int _backupDays = 1;

  SolarResult? _result; // null until the user presses Calculate
  bool _resultOutdated = false; // true if something changed after Calculate

  // Every change goes through here, so we can mark old results as outdated.
  void _update(VoidCallback change) {
    setState(() {
      change();
      if (_result != null) _resultOutdated = true;
    });
  }

  void _addAppliance(Appliance appliance) {
    _update(() => _appliances.add(appliance));
  }

  void _deleteAppliance(int index) {
    _update(() => _appliances.removeAt(index));
  }

  void _calculate() {
    if (_appliances.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one appliance first.')),
      );
      return;
    }

    setState(() {
      _result = SolarCalculator.calculate(
        appliances: _appliances,
        sunHours: _sunHours,
        isLithium: _isLithium,
        voltage: _voltage,
        panelRating: _panelRating,
        backupDays: _backupDays,
      );
      _resultOutdated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.dark,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.wb_sunny, color: AppColors.sun),
            SizedBox(width: 10),
            Text('Solar Calculator'),
          ],
        ),
      ),
      // Align + maxWidth keeps the page phone-sized when it runs in Chrome
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ApplianceForm(onAdd: _addAppliance),
                const SizedBox(height: 16),
                _buildApplianceList(),
                const SizedBox(height: 16),
                SettingsCard(
                  sunHours: _sunHours,
                  isLithium: _isLithium,
                  voltage: _voltage,
                  panelRating: _panelRating,
                  backupDays: _backupDays,
                  onSunHoursChanged: (v) => _update(() => _sunHours = v),
                  onBatteryTypeChanged: (v) => _update(() => _isLithium = v),
                  onVoltageChanged: (v) => _update(() => _voltage = v),
                  onPanelRatingChanged: (v) => _update(() => _panelRating = v),
                  onBackupDaysChanged: (v) => _update(() => _backupDays = v),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _calculate,
                  icon: const Icon(Icons.calculate),
                  label: const Text('Calculate'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.dark,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildResults(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildApplianceList() {
    final totalWh = SolarCalculator.dailyEnergyWh(_appliances);

    return SectionCard(
      title: 'Your appliances',
      trailing: Text(
        '${_appliances.length} items',
        style: const TextStyle(color: AppColors.grey),
      ),
      child: _appliances.isEmpty
          ? const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Text(
          'No appliances yet. Add one above.',
          style: TextStyle(color: AppColors.grey),
        ),
      )
          : Column(
        children: [
          // shrinkWrap + no scrolling, because the whole page already scrolls
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _appliances.length,
            itemBuilder: (context, index) => ApplianceTile(
              appliance: _appliances[index],
              onDelete: () => _deleteAppliance(index),
            ),
          ),
          const Divider(),
          Row(
            children: [
              const Text(
                'Total per day',
                style: TextStyle(color: AppColors.grey),
              ),
              const Spacer(),
              Text(
                formatKwh(totalWh),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    final result = _result;

    if (result == null) {
      return const SectionCard(
        title: 'Your solar system',
        child: Text(
          'Add your appliances, choose the settings, then press Calculate.',
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Your solar system',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            if (_resultOutdated)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.lightSun,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Press Calculate to update',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        ResultCard(
          highlighted: true,
          icon: Icons.bolt,
          label: 'Daily consumption',
          value: formatKwh(result.dailyWh),
          details: 'Peak load ${result.peakWatts.round()} W if everything is on',
        ),
        const SizedBox(height: 12),
        ResultCard(
          icon: Icons.solar_power,
          label: 'Solar panels',
          value: '${result.panelCount} × ${result.panelRating} W',
          details: 'You need about ${result.panelPowerNeeded.round()} W of panels',
        ),
        const SizedBox(height: 12),
        ResultCard(
          icon: Icons.battery_charging_full,
          label: 'Batteries',
          value: '${result.batteryCount} × ${result.batteryUnitAh} Ah',
          details: '${result.batteryAh.round()} Ah needed at ${result.voltage} V '
              '(${result.isLithium ? 'lithium' : 'lead-acid'})',
        ),
        const SizedBox(height: 12),
        ResultCard(
          icon: Icons.electrical_services,
          label: 'Inverter',
          value: '${formatNumber(result.inverterKva)} kVA',
          details:
          '${result.inverterWattsNeeded.round()} W needed with 25% safety margin',
        ),
        const SizedBox(height: 10),
        const Text(
          'These are estimates. Check the final system with a solar installer.',
          style: TextStyle(fontSize: 12, color: AppColors.grey),
        ),
      ],
    );
  }
}
