import 'package:flutter/material.dart';

class DetailBiodataPage extends StatelessWidget {
  final String name;
  final String city;
  final String role;

  const DetailBiodataPage({
    super.key,
    required this.name,
    required this.city,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController(text: name);
    final TextEditingController cityController = TextEditingController(text: city);
    final TextEditingController roleController = TextEditingController(text: role);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 229, 230, 218),
        title: const Text("Detailny Nih Bos"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Nama Komplit",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: cityController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Akamsi",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: roleController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Gawean",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.work),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "Kembali Ke Masa Lalu",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}