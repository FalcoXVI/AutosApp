import 'package:flutter/material.dart';

class QuizzPage extends StatefulWidget {
  const QuizzPage({super.key});

  @override
  State<QuizzPage> createState() => _QuizzPageState();
}

class _QuizzPageState extends State<QuizzPage> {
  final _formKey = GlobalKey<FormState>();
  final _carNameController = TextEditingController();

  @override
  void dispose() {
    _carNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.yellow,
          title: const Text("Auto Hinzufügen",
            style: TextStyle(color: Colors.blue),
          )
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [

              TextFormField(
                controller: _carNameController,
                decoration: const InputDecoration(
                  labelText: 'Auto Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Bitte einen Namen eingeben';
                  }
                  return null;
                },
              ),

              // const SizedBox(height: 16),
              // TextFormField(
              //   controller: _carNameController,
              //   decoration: const InputDecoration(
              //     labelText: 'Ölwechsel-Datum',
              //     border: OutlineInputBorder(),
              //   ),
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Bitte ein Datum eingeben';
              //     }
              //     return null;
              //   },
              // ),
              //
              // const SizedBox(height: 16),
              // TextFormField(
              //   controller: _carNameController,
              //   decoration: const InputDecoration(
              //     labelText: 'Ölwechsel-Kilometerstand',
              //     border: OutlineInputBorder(),
              //   ),
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Bitte einen Kilometerstand eingeben';
              //     }
              //     return null;
              //   },
              // ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${_carNameController.text} hinzugefügt')),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text("Speichern"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
