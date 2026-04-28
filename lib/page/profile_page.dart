import 'package:flutter/material.dart';
import 'package:flutter_p4/page/detail_biodata_page.dart';

class ProfilePage extends StatefulWidget {
  final String name;
  final String city;
  final String role;

  const ProfilePage({
    super.key,
    required this.name,
    required this.city,
    required this.role,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1504805572947-34fad45aed93?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA==',
                      scale: 1.0,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: Container(
                    alignment: const Alignment(0.0, 2.5),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1725653811863-8ca1776e126a?q=80&w=1528&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA==',
                      ),
                      radius: 60.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 60),

              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailBiodataPage(
                        name: widget.name,
                        city: widget.city,
                        role: widget.role,
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: Column(
                    children: [
                      Text(
                        widget.name.isEmpty ? "Namanya Oi, Belum Diisi" : widget.name,
                        style: const TextStyle(
                          fontSize: 25,
                          color: Colors.blueGrey,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.city.isEmpty ? "Kotanya Diisi!" : widget.city,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black45,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.role.isEmpty ? "Gak Nganggur, Kan?" : widget.role,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black45,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Tap biar lebih jelas",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blueAccent,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),
              Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          children: const [
                            Text(
                              "Project",
                              style: TextStyle(color: Colors.blueAccent, fontSize: 20, fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 7),
                            Text("67", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w300)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: const [
                            Text(
                              "Followers",
                              style: TextStyle(color: Colors.blueAccent, fontSize: 20, fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 7),
                            Text("66666", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w300)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}