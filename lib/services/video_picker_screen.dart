import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class VideoPickerScreen extends StatefulWidget {
  const VideoPickerScreen({super.key}); // ✅ استخدمنا super.key

  @override
  State<VideoPickerScreen> createState() => _VideoPickerScreenState();
}

class _VideoPickerScreenState extends State<VideoPickerScreen> {
  File? _videoFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickFromGallery() async {
    final XFile? pickedFile = await _picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _videoFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _pickFromCamera() async {
    final XFile? pickedFile = await _picker.pickVideo(
      source: ImageSource.camera,
    );

    if (pickedFile != null) {
      setState(() {
        _videoFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pick Video")),
      body: Center(
        child: _videoFile == null
            ? const Text("No video selected")
            : Text("Video selected: ${_videoFile!.path}"),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "btn1",
            onPressed: _pickFromGallery,
            tooltip: 'Pick from Gallery',
            child: const Icon(Icons.video_library),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "btn2",
            onPressed: _pickFromCamera,
            tooltip: 'Record Video',
            child: const Icon(Icons.videocam),
          ),
        ],
      ),
    );
  }
}
