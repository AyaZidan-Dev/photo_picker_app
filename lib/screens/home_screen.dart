import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_picker_app/screens/network_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  File? _image;

  Future<void> _pickImage(ImageSource source) async {
    bool hasNet = await NetworkService.isConnected();

    if (!hasNet) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("there is no internet connection"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      final pickedFile = await _imagePicker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.grey[200],

                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.teal, width: 3)
              ),
              child: _image == null
                  ? const Icon(Icons.image_outlined, size: 80, color: Colors.grey)
                  : ClipRRect(

                borderRadius: BorderRadius.circular(17),
                child: Image.file(
                  _image!,
                  width: 220,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),


            const SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _pickImage(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text("Camera"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _pickImage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text("Gallery"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (_image != null)
              TextButton.icon(
                onPressed: () => setState(() => _image = null),
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text("Remove Photo", style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ),
    );
  }
}