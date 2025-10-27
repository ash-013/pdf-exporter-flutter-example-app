import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pdf_exporter_app/models/data_entry_model.dart';
import 'package:pdf_exporter_app/services/firestore_service.dart';

class DataEntryScreen extends StatefulWidget {
  const DataEntryScreen({super.key});

  @override
  DataEntryScreenState createState() => DataEntryScreenState();
}

class DataEntryScreenState extends State<DataEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _categoryController = TextEditingController();
  final _valueController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Entry')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(labelText: 'Category'),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Required' : null,
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _valueController,
                decoration: InputDecoration(labelText: 'Value'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Required' : null,
              ),
              SizedBox(height: 32),
              ElevatedButton(onPressed: _submitData, child: Text('Submit')),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submitData() async {
    if (_formKey.currentState!.validate()) {
      final entry = DataEntry(
        category: _categoryController.text,
        value: double.parse(_valueController.text),
        timestamp: DateTime.now(),
        enteredBy: FirebaseAuth.instance.currentUser?.uid ?? 'anonymous_user',
      );

      await _firestoreService.addDataEntry(entry);

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Data submitted successfully')));
      }

      _categoryController.clear();
      _valueController.clear();
    }
  }
}
