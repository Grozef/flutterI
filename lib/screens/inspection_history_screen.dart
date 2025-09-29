import 'package:flutter/material.dart';
import '../services/inspection_service.dart';

class InspectionHistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inspection History')),
      body: FutureBuilder<List<String>>(
        future: getInspections(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error loading inspections'));
          } else if (snapshot.hasData) {
            final inspections = snapshot.data!;
            return ListView.builder(
              itemCount: inspections.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(inspections[index]),
                );
              },
            );
          } else {
            return Center(child: Text('No inspections saved'));
          }
        },
      ),
    );
  }
}
