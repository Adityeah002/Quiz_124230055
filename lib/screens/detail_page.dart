import 'package:flutter/material.dart';
import 'package:kuis/models/animal_list.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  Future<void> _launchUrl(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $urlString';
    }
  }


  @override 
  Widget build(BuildContext context) {
    final animal = dummyAnimals[index];
    final String imageUrl = animal.image; 
    final String wikipediaUrl = animal.wikipedia;

    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(animal.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Tipe: ${animal.type}", style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 16),
            Center(
              child: Container(
                height: 350,
                width: 250,
                margin: const EdgeInsets.only(bottom: 20.0),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const SizedBox(height: 15),
            Text("Berat: ${animal.weight}kg"),
            Text("Habitat: ${animal.habitat.join (', ')}"),
            Text("Tinggi: ${animal.height}cm"),
            Text("Aktivitas: ${animal.activities.join(', ')}"),
            
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  _launchUrl(wikipediaUrl);
                },
                icon: const Icon(Icons.public),
                label: const Text("Buka Link IMDb/Wikipedia"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 40),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ]
        ),
      ),
    );
  }
}