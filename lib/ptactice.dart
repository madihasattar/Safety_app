import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class myapp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,

      ),
      body: Wrap(
        runSpacing: 20,
        spacing: 10,
        children: [
          Container(
            height: 100,
            width: 100,
            color: Colors.orangeAccent,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.tealAccent,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.yellowAccent,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.pink,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.deepPurple,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.greenAccent,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.orangeAccent,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.blueGrey,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.white,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.green,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}