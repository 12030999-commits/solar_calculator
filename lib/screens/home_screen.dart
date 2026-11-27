import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../models/appliance.dart';
import '../utils/format.dart';
import '../widgets/appliance_form.dart';
import '../widgets/appliance_tile.dart';
import '../widgets/section_card.dart';

// The only screen of the app.
// It is a StatefulWidget because the list of appliances changes.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // No database: the appliances are kept in this list while the app is open.
  final List<Appliance> _appliances = [];

  void _addAppliance(Appliance appliance) {
    setState(() => _appliances.add(appliance));
  }

  void _deleteAppliance(int index) {
    setState(() => _appliances.removeAt(index));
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
                const SectionCard(
                  title: 'Settings',
                  child: Text('Sun hours, battery type and voltage will go here.'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {},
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
                const SectionCard(
                  title: 'Your solar system',
                  child: Text('The results will go here.'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildApplianceList() {
    double totalWh = 0;
    for (final appliance in _appliances) {
      totalWh += appliance.dailyWh;
    }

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
}
