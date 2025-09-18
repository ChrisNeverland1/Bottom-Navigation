import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ABOUT'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 25.0),
            child: Center(
              child: Image.network(
                'https://tse4.mm.bing.net/th/id/OIP.j9uGfwlZEgfLlCgumGoGLQHaFj?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
                alignment: Alignment.center,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Text(
                  'Missing logo shit',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 45.0),
            child: Center(
              child: Text('Im Chris Escote, BSIT-301',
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