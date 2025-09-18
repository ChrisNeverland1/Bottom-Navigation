import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CONTACT ME'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.symmetric(horizontal: 45.0),
            child: Center(
              child: Text('Chris Escote',
                style: TextStyle(fontSize: 20,
                    color: Colors.red,
                    fontWeight: FontWeight.w100),
              ),),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 45.0),
            child: Center(
              child: Text('escotechris2@gmail.com',
                style: TextStyle(fontSize: 20,
                    color: Colors.red,
                    fontWeight: FontWeight.w100),
              ),),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 45.0),
            child: Center(
              child: Text('09289209649',
                style: TextStyle(fontSize: 20,
                    color: Colors.red,
                    fontWeight: FontWeight.w100),
              ),),
          )
        ],
      ),
    );

  }
}