import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../widgets/section_card.dart';

// The only screen of the app.
// It is a StatefulWidget because later the data on it will change
// (appliances added/deleted, results calculated).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
                const SectionCard(
                  title: 'Add appliance',
                  child: Text('The form will go here.'),
                ),
                const SizedBox(height: 16),
                const SectionCard(
                  title: 'Your appliances',
                  child: Text('No appliances yet.'),
                ),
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
}
