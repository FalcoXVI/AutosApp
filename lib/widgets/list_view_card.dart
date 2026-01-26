import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter4life/screens/edit_card_screen.dart';

class ListViewCard extends StatelessWidget {
  final String text;
  const ListViewCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.5,
      child: ListTile(
        title: Text(text),
        leading: Icon(Icons.car_crash_outlined),
        trailing: PopupMenuButton<String>(
          icon: Icon(Icons.more_vert),
          onSelected: (value) {
            if (value == 'bearbeiten') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => EditCardScreen()));
            } else if (value == 'loeschen') {
              // TODO: Löschen-Logik
            }
          },
          itemBuilder: (BuildContext context) => [
            const PopupMenuItem<String>(
              value: 'bearbeiten',
              child: Row(
                children: [
                  Icon(Icons.edit),
                  SizedBox(width: 8),
                  Text('Bearbeiten'),
                ],
              ),
            ),
            const PopupMenuItem<String>(
              value: 'loeschen',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Löschen', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
