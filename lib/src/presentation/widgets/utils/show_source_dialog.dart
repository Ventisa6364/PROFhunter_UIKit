import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

Future<ImageSource?> chooseSource(BuildContext context) async {
  ImageSource? source;
  await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text('Choose source'),
      actions: [
        TextButton(
          onPressed: () {
            source = ImageSource.gallery;
            Navigator.pop(context);
          },
          child: Text('Gallery'),
        ),
        TextButton(
          onPressed: () {
            source = ImageSource.camera;
            Navigator.pop(context);
          },
          child: Text('Camera'),
        ),
      ],
    ),
  );

  return source;
}