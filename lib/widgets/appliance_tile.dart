import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../models/appliance.dart';
import '../utils/format.dart';

class ApplianceTile extends StatelessWidget{
  final Appliance appliance;
  final VoidCallback onDelete;

  const ApplianceTile({
    super.key,
    required this.appliance,
    required this.onDelete,
});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return ListTile(
     contentPadding: EdgeInsets.zero,
     leading: Container(
       width: 40,
       height: 40,
       decoration: BoxDecoration(
         color: AppColors.lightSun,borderRadius:
       BorderRadius.circular(12),
       ),
       child: const Icon(Icons.bolt,color: Color(0xFF9A5B00)),
     ),
     title: Text(
       appliance.name,
       style: const
       TextStyle(fontWeight: FontWeight.w600),
     ),
     subtitle: Text(
       '${formatNumber(appliance.watts)} W · '
           '${formatNumber(appliance.hours)} h/day · x${appliance.quantity}',
     ),
     trailing: Row(
       mainAxisSize: MainAxisSize.min,
         children: [
           Text(
             formatKwh(appliance.dailyWh),
             style: const
             TextStyle(fontWeight: FontWeight.w600),

           ),
           IconButton(icon: const
             Icon(Icons.delete_outline),
           color: AppColors.danger,
           tooltip: 'Delete',
           onPressed: onDelete,
           ),
         ],
     ),
   );
  }
}