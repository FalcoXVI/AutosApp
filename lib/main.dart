import 'package:flutter/material.dart';
import 'package:flutter4life/screens/create_card_screen.dart';
import 'package:flutter4life/screens/edit_card_screen.dart';
import 'package:flutter4life/widgets/list_view_card.dart';

void main() {
  runApp(StartApp());
}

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
