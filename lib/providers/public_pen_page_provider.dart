import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PublicPenPageProvider extends ChangeNotifier {

  final titleController = TextEditingController();
  final subTitleController = TextEditingController();
  final descriptionController = TextEditingController();
  final stabilityController = TextEditingController();
  final publisherController = TextEditingController();
  final phoneController = TextEditingController();

  File? selectedImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(
      ImageSource source,
      ) async {

    final XFile? image =
    await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );

    if (image != null) {

      selectedImage = File(
        image.path,
      );

      notifyListeners();
    }
  }

  String? validate() {

    if (titleController.text.trim().isEmpty) {
      return "Please enter title";
    }

    if (subTitleController.text.trim().isEmpty) {
      return "Please enter subtitle";
    }

    if (selectedImage == null) {
      return "Please select image";
    }

    if (descriptionController.text.trim().isEmpty) {
      return "Please enter description";
    }

    if (stabilityController.text.trim().isEmpty) {
      return "Please enter stability";
    }

    if (publisherController.text.trim().isEmpty) {
      return "Please enter publisher";
    }

    if (phoneController.text.trim().isEmpty) {
      return "Please enter mobile number";
    }

    if (phoneController.text.length != 10) {
      return "Please enter valid mobile number";
    }

    return null;
  }

  Future<bool> savePost() async {

    final error = validate();

    if (error != null) {
      return false;
    }

    // Future API Call

    return true;
  }

  @override
  void dispose() {
    titleController.dispose();
    subTitleController.dispose();
    descriptionController.dispose();
    stabilityController.dispose();
    publisherController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}