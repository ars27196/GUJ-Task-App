
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PostTaskScreen extends StatefulWidget {
  @override
  _PostTaskScreenState createState() => _PostTaskScreenState();
}

class _PostTaskScreenState extends State<PostTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _description = '';
  String _taskType = 'Service Request';
  String _locationArea = 'Satellite Town';

  final List<String> _taskTypes = ['Service Request', 'Service Offer', 'Item Transaction'];
  final List<String> _areas = [
    'Satellite Town',
    'WAPDA Town',
    'Model Town',
    'People\'s Colony',
    'Defense Road Sector',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Post New Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Title'),
                validator: (value) => value!.isEmpty ? 'Please enter a title' : null,
                onSaved: (value) => _title = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Description'),
                validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
                onSaved: (value) => _description = value!,
              ),
              DropdownButtonFormField(
                value: _taskType,
                items: _taskTypes.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) => setState(() => _taskType = value.toString()),
                decoration: InputDecoration(labelText: 'Task Type'),
              ),
              DropdownButtonFormField(
                value: _locationArea,
                items: _areas.map((area) {
                  return DropdownMenuItem(value: area, child: Text(area));
                }).toList(),
                onChanged: (value) => setState(() => _locationArea = value.toString()),
                decoration: InputDecoration(labelText: 'Location Area'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final user = FirebaseAuth.instance.currentUser;
                    if (user != null) {
                      await FirebaseFirestore.instance.collection('tasks').add({
                        'title': _title,
                        'description': _description,
                        'taskType': _taskType,
                        'locationArea': _locationArea,
                        'userId': user.uid,
                        'timestamp': FieldValue.serverTimestamp(),
                      });
                      Navigator.of(context).pop();
                    }
                  }
                },
                child: Text('Post Task'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
