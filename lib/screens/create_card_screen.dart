import 'package:flutter/material.dart';
import 'package:flutter4life/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final su = Supabase.instance.client;
int? _selectedTreibstoffId = 1;

class QuizzPage extends StatefulWidget {
  const QuizzPage({super.key});

  @override
  State<QuizzPage> createState() => _QuizzPageState();
}

class _QuizzPageState extends State<QuizzPage> {
  final _formKey = GlobalKey<FormState>();
  final _carNameController = TextEditingController();
  List<Map<String, dynamic>> _listTreibstoff = [];

  @override
  void dispose() {
    _carNameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _loadTreibstoff();
    super.initState();
  }

  void _loadTreibstoff() async {
    final data = await su.from('treibstoff').select();
    setState(() {
      _listTreibstoff = data;
    });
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


              const SizedBox(height: 20),
              DropdownButtonFormField<int>(
                  items: _listTreibstoff.map((eintrag) {
              return
              DropdownMenuItem<int>(
              value: eintrag['id'],
              child: Text(eintrag['treibstoff_bezeichnung']),
              );
              }).toList(),
                  onChanged: (neuerWert) {
                    setState(() {
                      _selectedTreibstoffId = neuerWert;
                    });}
              ),

      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${_carNameController.text} hinzugefügt')),
            );
            await su.from('auto').insert({'name': _carNameController.text, 'treibstoff_id': _selectedTreibstoffId});
            Navigator.pop(context);
          }
        },
        child: const Text("Speichern"),
      )
              ],
    ),)
    ,
    )
    ,
    );
  }
}
