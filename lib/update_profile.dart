import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:nearbuddy/app_user.dart';
import 'package:nearbuddy/custom_providers.dart';
import 'package:nearbuddy/edit_profile_class.dart';
import 'package:nearbuddy/profile_page.dart';
import 'package:provider/provider.dart';

class UpdateProfilePage extends StatefulWidget {
  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController aboutController = TextEditingController();

  final List<String> genderOptions = ['Male', 'Female', 'Other'];

  final List<String> interestOptions = ['Yes', 'No'];

  List<String> selectedInterestOptions = [];

  DateTime? selectedDate;

  String formattedDate = '';


  String selectedGender = '';

  Future<void> _pickDate(BuildContext context) async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 10),
      helpText: 'Select your date of birth',
    );

    if (picked != null && picked != selectedDate) {

      setState(() {
        selectedDate = picked;

        formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate!);

      });
    }
  }

  late UserProvider userProvider;


// Declare a map of interests to store Yes/No selections
  Map<String, bool> selectedInterests = {
    'Food': false,
    'Reading': false,
    'Swimming': false,
    'Programming': false,
    'Movies': false,
  };

  @override
  void initState() {
    super.initState();
    selectedDate = DateTime.now();
    formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate!);

    userProvider = Provider.of<UserProvider>(context, listen: false);

    userProvider.fetchAllUsers();

    print('current user is ${userProvider.user}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Consumer<UserProvider>(
            builder: (BuildContext context, value, Widget? child) {
              return Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '',
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {

                            print('selectedInterestOptions are ${selectedInterestOptions.length}');

                            AppUser profile = AppUser(
                              name: value.user!.name,
                              gender: selectedGender,
                              dob: formattedDate,
                              about: aboutController.text,
                              interests: selectedInterestOptions,
                              uid: value.user!.uid!,
                              email: value.user!.email!,
                              photoUrl: value.user!.photoUrl!,
                              // profileImage: imageFile!.path,
                            );

                            Provider.of<UserProvider>(context, listen: false).updateUser(profile).then((onValue){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> ProfilePage()));
                            });

                            // Provider.of<EditUserProfileProvider>(context, listen: false).addProfile(profile).then((val){
                            //   Navigator.push(context, MaterialPageRoute(builder: (context)=> ProfilePage()));
                            //
                            // }).onError((error, stackTrace){
                            //   print(error);
                            // });

                          },
                          child: const Text(
                            'Done',
                            style: TextStyle(
                              fontSize: 19,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Profile Image
                  CircleAvatar(
                    radius: 75,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage: Image.network(value.user!.photoUrl!).image ,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Profile Details Card
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    padding: const EdgeInsets.only(bottom: 80),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // Name Input
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: TextField(
                            controller: nameController,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                            decoration: const InputDecoration(
                              hintText: 'Your Name',
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Gender and Birthday
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Gender',
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                              ),
                              const Text(
                                'Birthday 🎂',
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    hintText: 'Select Gender',
                                  ),
                                  items: genderOptions
                                      .map((gender) => DropdownMenuItem(
                                    value: gender,
                                    child: Center(child: Text(gender)),
                                  ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGender = value!;
                                    });
                                    print('gender value $value');
                                  },
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: TextButton(
                                  onPressed: () {
                                    _pickDate(context);
                                  },
                                  child: selectedDate != null ? Text(formattedDate) :const Text(
                                    'Calendar 📅',
                                    style: TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Bio and Interests
                        Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'About',
                                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: aboutController,
                                  maxLines: null,
                                  decoration: const InputDecoration(
                                    hintText: 'Add your bio here',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                const SizedBox(height: 30),
                                const Text(
                                  'Interests',
                                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 16),

                                // Inside your widget build method
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: selectedInterests.keys.map((interest) {
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 12),
                                      child: DropdownButtonFormField<String>(
                                        decoration: InputDecoration(
                                          labelText: 'Interest in $interest?',
                                          border: const OutlineInputBorder(),
                                        ),
                                        value: selectedInterests[interest]! ? 'Yes' : 'No',
                                        items: ['Yes', 'No'].map((option) {
                                          return DropdownMenuItem<String>(
                                            value: option,
                                            child: Text(option),
                                          );
                                        }).toList(),
                                        onChanged: (value) {
                                          selectedInterestOptions.add(interest);
                                        },
                                      ),
                                    );
                                  }).toList(),
                                )

                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
