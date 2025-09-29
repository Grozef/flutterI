import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            child: Text('Field Inspect', style: TextStyle(color: Colors.white, fontSize: 24)),
            decoration: BoxDecoration(color: Colors.blue),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Dashboard'),
            onTap: () => Navigator.pushNamed(context, '/'),
          ),
          ListTile(
            leading: Icon(Icons.add),
            title: Text('New Inspection'),
            onTap: () => Navigator.pushNamed(context, '/new-inspection'),
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text('Inspection History'),
            onTap: () => Navigator.pushNamed(context, '/history'),
          ),
        ],
      ),
    );
  }
}
