import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePageProvider extends ChangeNotifier {
  //--------------------------------------
  // CONTROLLERS
  //--------------------------------------
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();

  //--------------------------------------
  // DROPDOWNS
  //--------------------------------------
  String? selectedGender;
  String? selectedConstituency;

  //--------------------------------------
  // DATE
  //--------------------------------------
  DateTime selectedDate = DateTime.now();

  //--------------------------------------
  // IMAGE
  //--------------------------------------
  File? profileImage;

  //--------------------------------------
  // LOADER
  //--------------------------------------
  bool isBusy = false;

  //--------------------------------------
  // GENDER LIST
  //--------------------------------------
  final List<String> genders = [
    "Male",
    "Female",
    "Others",
  ];

  //--------------------------------------
  // CONSTITUENCY LIST
  //--------------------------------------
  List<String> constituencyNames = [];

  //--------------------------------------
  // IMAGE PICKER
  //--------------------------------------
  final ImagePicker _picker = ImagePicker();

  //--------------------------------------
  // LOAD CONSTITUENCIES FROM GEOJSON
  //--------------------------------------
  Future<void> loadConstituencies() async {
    try {
      final jsonString = await rootBundle.loadString(
        "lib/assets/ConstituenciesAndhraPradesh.geojson",
      );

      final jsonData = jsonDecode(jsonString);

      final features = jsonData["features"];

      constituencyNames.clear();

      for (var feature in features) {
        final name = feature["properties"]["ac_name"];

        if (name != null &&
            name.toString().trim().isNotEmpty &&
            !constituencyNames.contains(name)) {
          constituencyNames.add(name);
        }
      }

      constituencyNames.sort();

      notifyListeners();
    } catch (e) {
      debugPrint(
        "Error loading constituencies : $e",
      );
    }
  }

  //--------------------------------------
  // CAMERA / GALLERY OPTIONS
  //--------------------------------------
  Future<void> pickImage(BuildContext context) async {
    final ImageSource? source =
    await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.white,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                  color: Colors.red,
                ),
                title: const Text(
                  "Take Photo",
                ),
                onTap: () {
                  Navigator.pop(
                    context,
                    ImageSource.camera,
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: Colors.red,
                ),
                title: const Text(
                  "Choose from Gallery",
                ),
                onTap: () {
                  Navigator.pop(
                    context,
                    ImageSource.gallery,
                  );
                },
              ),
            ],
          ),
        );
      },
    );

    if (source == null) return;

    final XFile? image = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image != null) {
      profileImage = File(image.path);

      notifyListeners();
    }
  }

  //--------------------------------------
  // DATE PICKER
  //--------------------------------------
  Future<void> selectDate(
      BuildContext context,
      ) async {
    final DateTime? pickedDate =
    await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      selectedDate = pickedDate;

      notifyListeners();
    }
  }

  //--------------------------------------
  // SET GENDER
  //--------------------------------------
  void setGender(String? value) {
    selectedGender = value;

    notifyListeners();
  }

  //--------------------------------------
  // SET CONSTITUENCY
  //--------------------------------------
  void setConstituency(String? value) {
    selectedConstituency = value;

    notifyListeners();
  }

  //--------------------------------------
  // VALIDATION
  //--------------------------------------
  String? validate() {
    if (firstNameController.text.trim().isEmpty) {
      return "Please enter first name";
    }

    if (lastNameController.text.trim().isEmpty) {
      return "Please enter last name";
    }

    if (selectedGender == null) {
      return "Please select gender";
    }

    if (phoneController.text.trim().isEmpty ||
        phoneController.text.length != 10 ||
        !"6789".contains(
          phoneController.text[0],
        )) {
      return "Please enter valid mobile number";
    }

    if (selectedConstituency == null) {
      return "Please select constituency";
    }

    return null;
  }

  //--------------------------------------
  // SAVE PROFILE
  //--------------------------------------
  Future<bool> saveProfile() async {
    final error = validate();

    if (error != null) {
      return false;
    }

    isBusy = true;
    notifyListeners();

    try {
      await Future.delayed(
        const Duration(seconds: 2),
      );

      // API CALL LATER

      isBusy = false;
      notifyListeners();

      return true;
    } catch (e) {
      isBusy = false;
      notifyListeners();

      return false;
    }
  }

  //--------------------------------------
  // SIGN OUT
  //--------------------------------------
  Future<bool> signOut() async {
    isBusy = true;

    notifyListeners();

    await Future.delayed(
      const Duration(seconds: 1),
    );

    isBusy = false;

    notifyListeners();

    return true;
  }

  //--------------------------------------
  // LOAD PROFILE DATA
  //--------------------------------------
  Future<void> loadProfile() async {
    // Local DB or API logic later

    notifyListeners();
  }

  //--------------------------------------
  // INITIALIZE
  //--------------------------------------
  Future<void> initialize() async {
    await loadConstituencies();

    await loadProfile();
  }

  //--------------------------------------
  // DISPOSE
  //--------------------------------------
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();

    super.dispose();
  }
}