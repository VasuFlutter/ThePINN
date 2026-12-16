import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/profile_page_provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfilePageProvider()..initialize(),
      child: Consumer<ProfilePageProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            backgroundColor: Colors.white,

            body: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      //--------------------------------
                      // HEADER
                      //--------------------------------
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(top: 60, bottom: 35),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black, Colors.red],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(25),
                            bottomRight: Radius.circular(25),
                          ),
                        ),

                        child: Column(
                          children: [
                            //--------------------------------
                            // CLOSE BUTTON
                            //--------------------------------
                            Align(
                              alignment: Alignment.topRight,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 20),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            //--------------------------------
                            // PROFILE IMAGE
                            //--------------------------------
                            Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                CircleAvatar(
                                  radius: 50,
                                  backgroundColor: Colors.white,
                                  backgroundImage: provider.profileImage != null
                                      ? FileImage(provider.profileImage!)
                                      : null,
                                  child: provider.profileImage == null
                                      ? const Icon(
                                          Icons.person,
                                          size: 60,
                                          color: Colors.grey,
                                        )
                                      : null,
                                ),

                                InkWell(
                                  onTap: () {
                                    provider.pickImage(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(7),
                                    decoration: const BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 15),

                            const Text(
                              "Update Profile",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                      ),

                      //--------------------------------
                      // FORM AREA
                      //--------------------------------
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            //--------------------------------
                            // FIRST NAME
                            //--------------------------------
                            TextField(
                              controller: provider.firstNameController,
                              decoration: InputDecoration(
                                labelText: "First Name",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            //--------------------------------
                            // LAST NAME
                            //--------------------------------
                            TextField(
                              controller: provider.lastNameController,
                              decoration: InputDecoration(
                                labelText: "Last Name",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            //--------------------------------
                            // GENDER
                            //--------------------------------
                            DropdownButtonFormField<String>(
                              value: provider.selectedGender,
                              decoration: InputDecoration(
                                labelText: "Gender",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              items: provider.genders
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e),
                                    ),
                                  )
                                  .toList(),
                              onChanged: provider.setGender,
                            ),

                            const SizedBox(height: 20),

                            //--------------------------------
                            // DATE OF BIRTH
                            //--------------------------------
                            InkWell(
                              onTap: () {
                                provider.selectDate(context);
                              },
                              child: Container(
                                height: 60,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_month),
                                    const SizedBox(width: 15),
                                    Text(
                                      DateFormat(
                                        "dd/MM/yyyy",
                                      ).format(provider.selectedDate),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),
                            //--------------------------------
                            // PHONE NUMBER
                            //--------------------------------
                            TextField(
                              controller: provider.phoneController,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              decoration: InputDecoration(
                                counterText: "",
                                labelText: "Mobile Number",
                                prefixIcon: const Icon(Icons.phone),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            //--------------------------------
                            // CONSTITUENCY
                            //--------------------------------
                            DropdownButtonFormField<String>(
                              value: provider.selectedConstituency,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: "Choose Constituency",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              items: provider.constituencyNames
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(
                                        e,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: provider.setConstituency,
                            ),

                            const SizedBox(height: 35),

                            //--------------------------------
                            // BUTTONS
                            //--------------------------------
                            Row(
                              children: [
                                //--------------------------------
                                // SIGN OUT
                                //--------------------------------
                                Expanded(
                                  child: SizedBox(
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        final result = await showDialog<bool>(
                                          context: context,
                                          builder: (_) {
                                            return AlertDialog(
                                              title: const Text(
                                                "Confirm Sign Out",
                                              ),
                                              content: const Text(
                                                "Are you sure you want to sign out?",
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(
                                                      context,
                                                      false,
                                                    );
                                                  },
                                                  child: const Text("No"),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(
                                                      context,
                                                      true,
                                                    );
                                                  },
                                                  child: const Text("Yes"),
                                                ),
                                              ],
                                            );
                                          },
                                        );

                                        if (result == true) {
                                          await provider.signOut();

                                          if (!context.mounted) {
                                            return;
                                          }

                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                "Signed Out Successfully",
                                              ),
                                            ),
                                          );

                                          Navigator.pop(context);
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.black,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        "SIGN OUT",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 15),

                                //--------------------------------
                                // UPDATE BUTTON
                                //--------------------------------
                                Expanded(
                                  child: SizedBox(
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        final success = await provider
                                            .saveProfile();

                                        if (!context.mounted) {
                                          return;
                                        }

                                        if (success) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                "Profile Updated Successfully",
                                              ),
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                provider.validate() ?? "",
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),

                                      child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [Colors.black, Colors.red],
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: const Text(
                                            "UPDATE",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                //--------------------------------
                // LOADING OVERLAY
                //--------------------------------
                if (provider.isBusy)
                  Container(
                    color: Colors.black54,
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
