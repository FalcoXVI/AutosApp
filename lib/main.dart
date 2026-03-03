import 'package:flutter/material.dart';
import 'package:flutter4life/screens/create_card_screen.dart';
import 'package:flutter4life/screens/edit_card_screen.dart';
import 'package:flutter4life/widgets/list_view_card.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://qnwoutdxczehbxpxyuhg.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFud291dGR4Y3plaGJ4cHh5dWhnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAwMzYyODMsImV4cCI6MjA4NTYxMjI4M30.MG2IgsqAkjT7NeHI_ygY4Zy9v_GnS09F8R8jWaIDr8Y',
  );
  runApp(StartApp());
}
final su = Supabase.instance.client;

class StartApp extends StatelessWidget{
  Widget build(BuildContext context){
    return MaterialApp(
        home: StartPage());
  }
}

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.yellow,
        title: Text(
          "Autos",
          style: TextStyle(color: Colors.blue),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 550,
                child: ListView(
                  children: [
                    ListViewCard(text: "Passat"),
                  ],
                ),
              ),
              Padding(padding: EdgeInsets.all(8)),
              Divider(),
              Padding(padding: EdgeInsets.all(8)),
              Text("Neues Auto hinzufügen?"),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => QuizzPage()),
                  );
                },
                child: Text("Auto hinzufügen"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
