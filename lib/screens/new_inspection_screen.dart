// lib/screens/new_inspection_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../widgets/select_equipement_dialog.dart';

class NewInspectionScreen extends StatefulWidget {
  const NewInspectionScreen({Key? key}) : super(key: key);

  @override
  _NewInspectionScreenState createState() => _NewInspectionScreenState();
}

class _NewInspectionScreenState extends State<NewInspectionScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final List<Map<String, dynamic>> equipments = [
    {
      'name': 'Excavator - CAT 320',
      'id': 'EX-320-01',
      'subjects': ['Hydraulic Hoses', 'Bucket Teeth', 'Cab Controls']
    },
    {
      'name': 'Tower Crane - TC-550',
      'id': 'TC-550-02',
      'subjects': []
    },
    {
      'name': 'Concrete Mixer - CM-42',
      'id': 'CM-42-07',
      'subjects': []
    },
    {
      'name': 'Scissor Lift - SL-200',
      'id': 'SL-200-04',
      'subjects': []
    },
    {
      'name': 'Generator - GEN-15kW',
      'id': 'GEN-15-11',
      'subjects': ['Fuel Lines']
    },
  ];

  Map<String, dynamic>? selectedEquipment;
  Map<String, String> subjectStatus = {};
  XFile? _image;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _initializeSubjectStatus(Map<String, dynamic> equipment) {
    setState(() {
      subjectStatus.clear();
      for (var subject in equipment['subjects']) {
        subjectStatus[subject] = 'Draft'; // État par défaut
      }
    });
  }

  Future<void> _takePhoto() async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        setState(() {
          _image = image;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la prise de photo : $e')),
      );
    }
  }

  Future<void> _uploadPhoto() async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _image = image;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du chargement de la photo : $e')),
      );
    }
  }

  Future<void> _addSubject() async {
    final TextEditingController subjectController = TextEditingController();
    final newSubject = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Subject'),
        content: TextField(
          controller: subjectController,
          decoration: const InputDecoration(hintText: 'Enter subject name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, subjectController.text);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (newSubject != null && newSubject.isNotEmpty) {
      setState(() {
        selectedEquipment!['subjects'].add(newSubject);
        subjectStatus[newSubject] = 'Draft';
      });
    }
    subjectController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedEquipment != null ? 'Inspection: ${selectedEquipment!['id']}' : 'New Inspection'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Project Details'),
                    content: const Text('Riverside Bridge Project'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text(
                'Project: Riverside Bridge',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
      body: selectedEquipment == null
          ? const Center(
              child: Text('Select an equipment to start inspection'),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selected Equipment',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selectedEquipment!['name'],
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text('${selectedEquipment!['subjects'].length} subjects'),
                            const SizedBox(height: 8),
                            ...selectedEquipment!['subjects'].map<Widget>((subject) {
                              return ListTile(
                                title: Text(subject),
                                trailing: DropdownButton<String>(
                                  value: subjectStatus[subject] ?? 'Draft',
                                  hint: const Text('Draft'),
                                  items: ['Draft', 'Submitted', 'Validated'].map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  onChanged: (newValue) {
                                    if (newValue != null) {
                                      setState(() {
                                        subjectStatus[subject] = newValue;
                                      });
                                    }
                                  },
                                ),
                              );
                            }).toList(),
                            TextButton.icon(
                              onPressed: _addSubject,
                              icon: const Icon(Icons.add),
                              label: const Text('Add Subject'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Hydraulic Hoses',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: _takePhoto,
                                  icon: const Icon(Icons.camera_alt),
                                  label: const Text('Take Photo'),
                                ),
                                TextButton.icon(
                                  onPressed: _uploadPhoto,
                                  icon: const Icon(Icons.upload),
                                  label: const Text('Upload Photo'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              height: 200,
                              color: Colors.grey[200],
                              child: _image == null
                                  ? const Center(child: Text('Photo preview'))
                                  : Image.file(File(_image!.path), fit: BoxFit.cover),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Notes',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: TextField(
                          controller: _notesController,
                          maxLines: 5,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Add notes here...',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Opening SelectEquipmentDialog');
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return SelectEquipmentDialog(
                equipments: equipments,
                onSelect: (equipment) {
                  setState(() {
                    selectedEquipment = equipment;
                    _initializeSubjectStatus(equipment);
                  });
                  Navigator.of(context).pop();
                },
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}