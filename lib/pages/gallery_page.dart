import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class GalleryPage extends StatelessWidget {

  final List<Map<String, String>> imgList = [

    {
      'url' : 'https://images-na.ssl-images-amazon.com/images/S/pv-target-images/ba1a259deb2c8b03ff551075520bbe82e5959cbdf029f8049f9fe566610e53f0._RI_V_TTW_.jpg',
      'description' : 'ATTACK ON TITAN',
    },

    {
      'url' : 'https://tse2.mm.bing.net/th/id/OIP.YXooZMo86GZ3Ua16j7uAHQHaEK?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'YUYU HAKUSHO',
    },

    {
      'url' : 'https://tse3.mm.bing.net/th/id/OIP.oQEHGf6Jn4s4THsFU-Vp6AHaD4?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'NOBLESSE',
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GALLERY'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
            child: Center(
              child: Text(
                'GALLERY',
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