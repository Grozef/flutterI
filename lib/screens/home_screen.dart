import 'package:flutter/material.dart';
// import '../widgets/custom_drawer.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left Drawer
          Container(
            width: 250,
            color: Colors.grey[100],
            child: Column(
              children: [
                // Menu Header
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.assessment, color: Colors.blue),
                      SizedBox(width: 8),
                      Text('Field Inspect', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                // Offline State
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Icon(Icons.circle, color: Colors.green, size: 12),
                      SizedBox(width: 8),
                      Text('Offline', style: TextStyle(color: Colors.green)),
                    ],
                  ),
                ),
                Divider(),
                // Menu Elements
                ListTile(
                  leading: Icon(Icons.home, color: Colors.grey),
                  title: Text('Dashboard', style: TextStyle(color: Colors.grey)),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.add, color: Colors.blue),
                  title: Text('New Inspection', style: TextStyle(color: Colors.blue)),
                  onTap: () => Navigator.pushNamed(context, '/new-inspection'),
                ),
                ListTile(
                  leading: Icon(Icons.history, color: Colors.grey),
                  title: Text('Inspection History', style: TextStyle(color: Colors.grey)),
                  onTap: () => Navigator.pushNamed(context, '/history'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.settings, color: Colors.grey),
                  title: Text('Settings', style: TextStyle(color: Colors.grey)),
                  onTap: () {},
                ),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Welcome back', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 40),
                  // Cards
                  Row(
                    children: [
                      // Card "Start Inspection"
                      Expanded(
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Start Inspection', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                SizedBox(height: 10),
                                Text('Create a new on-site inspection. Works fully offline.'),
                                SizedBox(height: 20),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                  ),
                                  onPressed: () => Navigator.pushNamed(context, '/new-inspection'),
                                  child: Text('+ Create New Inspection', style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      // Card "History"
                      Expanded(
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                SizedBox(height: 10),
                                Text('Review past inspections and validation status.'),
                                SizedBox(height: 20),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                  ),
                                  onPressed: () => Navigator.pushNamed(context, '/history'),
                                  child: Text('View Inspection History', style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
