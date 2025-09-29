// lib/widgets/select_equipment_dialog.dart
import 'package:flutter/material.dart';

class SelectEquipmentDialog extends StatelessWidget {
  final List<Map<String, dynamic>> equipments;
  final Function(Map<String, dynamic>) onSelect;

  const SelectEquipmentDialog({
    Key? key,
    required this.equipments,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Equipment'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: equipments.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(equipments[index]['name']),
              subtitle: Text(equipments[index]['id']),
              onTap: () => onSelect(equipments[index]),
            );
          },
        ),
      ),
    );
  }
}
