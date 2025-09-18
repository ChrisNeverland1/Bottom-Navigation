import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ProjectsPage extends StatelessWidget {

  final List<Map<String, String>> imgList = [

    {
      'url' : 'https://wallpapers.com/images/file/initial-d-pictures-bf3zekkpoaaju9yh.jpg',
      'description' : 'Toyota AE86',
    },

    {
      'url' : 'https://th.bing.com/th/id/OIP.d4Ol5U1laDlkjOcMkCf_nwHaEK?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'Assetto Corsa',
    },

    {
      'url' : 'https://tse3.mm.bing.net/th/id/OIP.4gRMIlDUoE6k13qLA91joQHaEK?r=0&w=1920&h=1080&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'NOBLESSE',
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PROJECTS'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
            child: Center(
              child: Text(
                'PROJECTS',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
          ),

          Padding(padding: const EdgeInsets.symmetric(vertical: 20.2),
            child: CarouselSlider(
              options: CarouselOptions(
                height: 300.0,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
              items: imgList.map((item) {
                return Container (
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          item['url']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTracer) => const Icon(Icons.error),
                        ),
                      ),

                      Container(
                        color: Colors.red.withOpacity(0.5),
                        padding: const EdgeInsets.all(8.0),
                        margin: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          item['description']!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,

                        ),
                      ),

                    ],
                  ),

                );
              }).toList(),
            ),
          ),

        ],
      ),
    );

  }
}