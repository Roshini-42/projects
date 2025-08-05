import 'dart:io';

import 'package:auth4/splash.dart';
import 'package:auth4/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerPage extends StatefulWidget {
  const ImagePickerPage({super.key});

  @override
  State<ImagePickerPage> createState() => _ImagePickerPageState();
}

class _ImagePickerPageState extends State<ImagePickerPage> {
  bool dark=true;
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Picker Example')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 50.0),
            child:  ClipRRect(
              borderRadius: BorderRadius.circular(100.0),
              child: _image == null
                  ? const Text('No image selected.')
                  : Image.file(_image!,fit: BoxFit.fill,height: 200,width: 200,),
            ),
          ),


        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: () => _pickImage(ImageSource.gallery),
            heroTag: 'galleryBtn',
            child: const Icon(Icons.photo_library),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () => _pickImage(ImageSource.camera),
            heroTag: 'cameraBtn',
            child: const Icon(Icons.camera_alt),
          ),
          ListTile(
            title:Text("Theme Mode"),
            trailing: Container(height:50,width:100,child: theme(them: "$dark")),
          ),
          OutlinedButton(onPressed: ()
          async {
            await FirebaseAuth.instance.signOut();
            Navigator.pushReplacement(context, MaterialPageRoute(
                builder: (context)=>Splash()));

          }, child: Text("Logout")),
        ],
      ),


    );
  }
}
