import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
        trailing: IconButton(
            onPressed: () {

            },
            icon: Icon(Icons.more_vert)
        ),
      ),
    );
  }
}
