import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/public_pen_page_provider.dart';

class PublicPenPage extends StatelessWidget {
  const PublicPenPage({super.key});

  Future<void> _showImageOptions(
      BuildContext context,
      PublicPenPageProvider provider,
      ) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Choose Image",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ListTile(
                  leading: const Icon(
                    Icons.camera_alt,
                    color: Colors.red,
                  ),
                  title: const Text(
                    "Camera",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(context);

                    await provider.pickImage(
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
                    "Gallery",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(context);

                    await provider.pickImage(
                      ImageSource.gallery,
                    );
                  },
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  InputDecoration _inputDecoration(
      String label,
      ) {
    return InputDecoration(
      labelText: label,

      labelStyle: const TextStyle(
        color: Colors.red,
      ),

      filled: true,
      fillColor: Colors.black,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.red,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PublicPenPageProvider(),

      child: Consumer<PublicPenPageProvider>(
        builder: (
            context,
            provider,
            child,
            ) {
          return Scaffold(
            backgroundColor: Colors.black,

            appBar: AppBar(
              backgroundColor: Colors.black,
              centerTitle: true,

              iconTheme: const IconThemeData(
                color: Colors.red,
              ),

              title: const Text(
                "PUBLIC PEN",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [

                  //--------------------------------
                  // IMAGE SECTION
                  //--------------------------------
                  GestureDetector(
                    onTap: () {
                      _showImageOptions(
                        context,
                        provider,
                      );
                    },

                    child: Container(
                      height: 220,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius:
                        BorderRadius.circular(
                          20,
                        ),

                        border: Border.all(
                          color: Colors.red,
                          width: 2,
                        ),
                      ),

                      child:
                      provider.selectedImage == null
                          ? const Column(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .center,
                        children: [
                          Icon(
                            Icons.add_a_photo,
                            size: 60,
                            color: Colors.red,
                          ),

                          SizedBox(
                            height: 10,
                          ),

                          Text(
                            "Upload Image",
                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 18,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          SizedBox(
                            height: 5,
                          ),

                          Text(
                            "Camera or Gallery",
                            style: TextStyle(
                              color:
                              Colors.grey,
                            ),
                          ),
                        ],
                      )
                          : ClipRRect(
                        borderRadius:
                        BorderRadius
                            .circular(
                          18,
                        ),
                        child: Image.file(
                          provider
                              .selectedImage!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  //--------------------------------
                  // TITLE
                  //--------------------------------
                  TextField(
                    controller:
                    provider.titleController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration:
                    _inputDecoration(
                      "Title",
                    ),
                  ),

                  const SizedBox(height: 15),

                  //--------------------------------
                  // SUBTITLE
                  //--------------------------------
                  TextField(
                    controller:
                    provider.subTitleController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration:
                    _inputDecoration(
                      "Subtitle",
                    ),
                  ),

                  const SizedBox(height: 15),

                  //--------------------------------
                  // DESCRIPTION
                  //--------------------------------
                  TextField(
                    controller: provider
                        .descriptionController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    maxLines: 5,

                    decoration:
                    _inputDecoration(
                      "Description",
                    ),
                  ),

                  const SizedBox(height: 15),

                  //--------------------------------
                  // STABILITY
                  //--------------------------------
                  TextField(
                    controller: provider
                        .stabilityController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration:
                    _inputDecoration(
                      "Stability",
                    ),
                  ),

                  const SizedBox(height: 15),

                  //--------------------------------
                  // PUBLISHER
                  //--------------------------------
                  TextField(
                    controller: provider
                        .publisherController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration:
                    _inputDecoration(
                      "Publisher",
                    ),
                  ),

                  const SizedBox(height: 15),

                  //--------------------------------
                  // PHONE
                  //--------------------------------
                  TextField(
                    controller:
                    provider.phoneController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    keyboardType:
                    TextInputType.phone,

                    maxLength: 10,

                    decoration:
                    _inputDecoration(
                      "Mobile Number",
                    ),
                  ),

                  const SizedBox(height: 25),

                  //--------------------------------
                  // SAVE BUTTON
                  //--------------------------------
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.red,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius
                              .circular(
                            15,
                          ),
                        ),
                      ),

                      onPressed: () async {
                        final success =
                        await provider
                            .savePost();

                        if (!context.mounted) {
                          return;
                        }

                        if (success) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Post Saved Successfully",
                              ),
                            ),
                          );

                          Navigator.pop(
                            context,
                          );
                        } else {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            SnackBar(
                              content: Text(
                                provider
                                    .validate() ??
                                    "",
                              ),
                            ),
                          );
                        }
                      },

                      child: const Text(
                        "SAVE",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}