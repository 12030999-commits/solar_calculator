import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../models/appliance.dart';
import '../utils/format.dart';
import 'section_card.dart';

// The "Add appliance" card: a dropdown of common appliances,
// text fields, and an Add button that checks the input first.
class ApplianceForm extends StatefulWidget {
  // The screen gives this function; the form calls it with the new appliance.
  final void Function(Appliance appliance) onAdd;

  const ApplianceForm({super.key, required this.onAdd});

  @override
  State<ApplianceForm> createState() => _ApplianceFormState();
}

class _ApplianceFormState extends State<ApplianceForm> {
  final _nameController = TextEditingController();
  final _wattsController = TextEditingController();
  final _hoursController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');

  int? _selectedPreset; // index in appliancePresets, or null
  String? _error; // error message to show, or null

  @override
  void dispose() {
    _nameController.dispose();
    _wattsController.dispose();
    _hoursController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  // When the user picks a common appliance, fill the fields for them.
  void _choosePreset(int? index) {
    if (index == null) return;
    final preset = appliancePresets[index];
    setState(() {
      _selectedPreset = index;
      _nameController.text = preset.name;
      _wattsController.text = formatNumber(preset.watts);
      _hoursController.text = formatNumber(preset.hours);
      _error = null;
    });
  }

  void _addAppliance() {
    final name = _nameController.text.trim();
    final watts = double.tryParse(_wattsController.text.trim());
    final hours = double.tryParse(_hoursController.text.trim());
    final quantity = int.tryParse(_quantityController.text.trim());

    // Check the input before adding anything
    String? error;
    if (name.isEmpty) {
      error = 'Please enter the appliance name.';
    } else if (watts == null || watts <= 0) {
      error = 'Watts must be a number greater than 0.';
    } else if (hours == null || hours <= 0 || hours > 24) {
      error = 'Hours per day must be between 0 and 24.';
    } else if (quantity == null || quantity < 1) {
      error = 'Quantity must be a whole number (1 or more).';
    }

    if (error != null) {
      setState(() => _error = error);
      return;
    }

    widget.onAdd(Appliance(
      name: name,
      watts: watts!,
      hours: hours!,
      quantity: quantity!,
    ));

    // Clear the form for the next appliance
    setState(() {
      _selectedPreset = null;
      _error = null;
      _nameController.clear();
      _wattsController.clear();
      _hoursController.clear();
      _quantityController.text = '1';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Add appliance',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InputDecorator(
            decoration: const InputDecoration(labelText: 'Common appliances'),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: _selectedPreset,
                isExpanded: true,
                isDense: true,
                hint: const Text('Choose one (optional)'),
                items: [
                  for (int i = 0; i < appliancePresets.length; i++)
                    DropdownMenuItem(
                      value: i,
                      child: Text(appliancePresets[i].name),
                    ),
                ],
                onChanged: _choosePreset,
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Appliance name'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _numberField(_wattsController, 'Watts')),
              const SizedBox(width: 10),
              Expanded(child: _numberField(_hoursController, 'Hours/day')),
              const SizedBox(width: 10),
              Expanded(child: _numberField(_quantityController, 'Quantity')),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: const TextStyle(color: AppColors.danger)),
          ],
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: _addAppliance,
            icon: const Icon(Icons.add),
            label: const Text('Add appliance'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.sun,
              foregroundColor: AppColors.dark,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label),
    );
  }
}
