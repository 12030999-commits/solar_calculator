import 'package:flutter/material.dart';

import '../app_colors.dart';
import 'section_card.dart';

// The "Settings" card: sun hours, battery type, voltage, panel size, backup days.
// It doesn't keep the values itself: the screen gives them and gets
// told when the user changes something (through the onChanged functions).
class SettingsCard extends StatelessWidget {
  final double sunHours;
  final bool isLithium;
  final int voltage;
  final int panelRating;
  final int backupDays;

  final ValueChanged<double> onSunHoursChanged;
  final ValueChanged<bool> onBatteryTypeChanged;
  final ValueChanged<int> onVoltageChanged;
  final ValueChanged<int> onPanelRatingChanged;
  final ValueChanged<int> onBackupDaysChanged;

  const SettingsCard({
    super.key,
    required this.sunHours,
    required this.isLithium,
    required this.voltage,
    required this.panelRating,
    required this.backupDays,
    required this.onSunHoursChanged,
    required this.onBatteryTypeChanged,
    required this.onVoltageChanged,
    required this.onPanelRatingChanged,
    required this.onBackupDaysChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Settings',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Sun hours slider
          Row(
            children: [
              const Expanded(child: _Label('Peak sun hours')),
              Text(
                '${sunHours.toStringAsFixed(1)} h',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Slider(
            value: sunHours,
            min: 3,
            max: 7,
            divisions: 8, // steps of 0.5
            activeColor: AppColors.sun,
            onChanged: onSunHoursChanged,
          ),
          const Text(
            'Default is 5 hours, typical for Lebanon.',
            style: TextStyle(fontSize: 12, color: AppColors.grey),
          ),
          const SizedBox(height: 16),

          // Battery type
          const _Label('Battery type'),
          const SizedBox(height: 8),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: true, label: Text('Lithium')),
              ButtonSegment(value: false, label: Text('Lead-acid')),
            ],
            selected: {isLithium},
            onSelectionChanged: (selection) =>
                onBatteryTypeChanged(selection.first),
          ),
          const SizedBox(height: 16),

          // System voltage
          const _Label('System voltage'),
          const SizedBox(height: 8),
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              for (final v in [12, 24, 48])
                ButtonSegment(value: v, label: Text('$v V')),
            ],
            selected: {voltage},
            onSelectionChanged: (selection) =>
                onVoltageChanged(selection.first),
          ),
          const SizedBox(height: 16),

          // Panel size + backup days, side by side
          const Text(
            'Panel size is written on the panel. 550 W is the common size today',
                style: TextStyle(fontSize: 12, color: AppColors.grey),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Panel size'),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: panelRating,
                      isExpanded: true,
                      isDense: true,
                      items: [
                        for (final w in [400, 450, 550, 600])
                          DropdownMenuItem(value: w, child: Text('$w W')),
                      ],
                      onChanged: (value) {
                        if (value != null) onPanelRatingChanged(value);
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Backup days',
                    contentPadding: EdgeInsets.symmetric(horizontal: 4),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        tooltip: 'Fewer days',
                        onPressed: backupDays > 1
                            ? () => onBackupDaysChanged(backupDays - 1)
                            : null,
                      ),
                      Text(
                        '$backupDays',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        tooltip: 'More days',
                        onPressed: backupDays < 5
                            ? () => onBackupDaysChanged(backupDays + 1)
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Small grey label above each setting
class _Label extends StatelessWidget {
  final String text;

  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.grey,
      ),
    );
  }
}
