import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final void Function(String name, String city, String role) onBiodataSubmitted;
  final void Function() onBiodataDeleted;

  const BerandaPage({super.key, required this.onBiodataSubmitted , required this.onBiodataDeleted,});

  @override
  State<BerandaPage> createState() => _BerandaPage();
}

class _BerandaPage extends State<BerandaPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 133, 105, 71),
        title: const Text("LinkedIn Abal-Abal"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nama Komplit",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: "Akamsi Mana",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _roleController,
              decoration: const InputDecoration(
                labelText: "Gawean",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.work),
              ),
            ),
            const SizedBox(height: 20),

            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Yakin Nih?"),
                  content: AlertContentText("Mau Nambahin Data Ga"),
                  onConfirmButtonPressed: (ctx) {
                    widget.onBiodataSubmitted(
                      _nameController.text,
                      _cityController.text,
                      _roleController.text,
                    );
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Udah Ditambahin Tuh!"),
                      borderRadius: 0,
                    ).show(context);
                    Navigator.pop(ctx);
                  },
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text("Submit", style: TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 10),

            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Yakin Nih?"),
                  content: AlertContentText("Rill Kah Mau Ngapus Data"),
                  onConfirmButtonPressed: (ctx) {
                      widget.onBiodataDeleted();
                      _nameController.clear();
                      _cityController.clear();
                      _roleController.clear();
                      Navigator.of(ctx).pop();
                      CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Daatanya Dah Diapus!"),
                      borderRadius: 0,
                      ).show(context);
                  },
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 176, 8, 8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text("Delete", style: TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 10),

            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("Tutup"),
                      ),
                    ],
                    title: const Text("AlertDialog"),
                    contentPadding: const EdgeInsets.all(20),
                    content: const Text("Hei Antek-Antek Asheng!!!"),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text("Show Dialog", style: TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}