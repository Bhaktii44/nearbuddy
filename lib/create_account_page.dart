import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nearbuddy/app_user.dart';
import 'package:nearbuddy/update_profile.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

import 'custom_providers.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {


  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  File? imageFile;
  ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final picked = await picker.pickImage(source: source, imageQuality: 80);
    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(CupertinoIcons.back)),
        title: Text("Create Account",
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.85,
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 250,
                // color: Colors.red,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.black,
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white,
                        backgroundImage: imageFile == null ? Image.asset("assets/profile_image.png",
                          fit: BoxFit.cover,
                          color: Colors.black,
                        ).image : FileImage(imageFile!),
                      ),
                    ),

                    Positioned(
                      bottom: 60,
                      right: 120,
                      child: IconButton.filledTonal(
                        onPressed: (){
                          customBottomSheet();
                        },
                        icon: Icon(CupertinoIcons.pen),
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Name',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                    )
                  ),
                  customTextField('name', nameController),
                  SizedBox(height: 10,),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email ID',
                    style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600
                      ),
                  ),
                  customTextField('Email ID', emailController),
                  SizedBox(height: 10,),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Password',
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                  customTextField('Password', passwordController),
                  SizedBox(height: 10,),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Confirm Password',
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                  customTextField('Confirm Password', confirmPasswordController),
                  SizedBox(height: 10,),
                ],
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: (){

                  if(nameController.text.isEmpty || emailController.text.isEmpty || passwordController.text.isEmpty || confirmPasswordController.text.isEmpty || imageFile == null){
                    customAlert(AlertType.error, 'Error', 'All fields are required');
                  }
                  else{

                    AppUser newAppUser = AppUser(
                      name: nameController.text,
                      email: emailController.text,
                      photoUrl: imageFile!.path,
                      password: passwordController.text,
                      confirmPassword: confirmPasswordController.text,
                    );

                    print(newAppUser.name);

                    Provider.of<UserProvider>(context, listen: false).saveUserToFirebase(newAppUser).then((onValue){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateProfilePage()));
                    });


                  }
                },
                child: Text('Submit',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              )

            ],
          ),
        ),
      )
    );
  }


  customTextField(String hintText, TextEditingController controller){
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          color: Colors.black,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
        ),

      ),
    );

  }

  customBottomSheet(){
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.25,
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ListTile(
                leading: Icon(CupertinoIcons.camera),
                title: Text('Camera'),
                onTap: (){
                  pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(CupertinoIcons.photo),
                title: Text('Gallery'),
                onTap: (){
                  pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: Icon(CupertinoIcons.xmark),
                title: Text('Cancel'),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
            ]
          )
        );
      },
    );
  }

  customAlert(AlertType type, String title, String desc){
    return Alert(
      context: context,
      type: type,
      title: title,
      desc: desc,
      buttons: [
        DialogButton(
          child: Text(
            "Okay",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          onPressed: () => Navigator.pop(context),
          width: 120,
        )
      ],
    ).show();
  }
}
