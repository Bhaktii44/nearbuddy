import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nearbuddy/app_user.dart';
import 'package:nearbuddy/create_account_page.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nearbuddy/discover_person_list_page.dart';
import 'package:nearbuddy/search_page.dart';
import 'package:nearbuddy/update_profile.dart';
import 'package:provider/provider.dart';

import 'custom_providers.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscureText = true;

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate login delay
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isLoading = false);
        final email = _emailController.text.trim();
        final password = _passwordController.text;

        // TODO: Replace with real login logic
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Logged in as $email")),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login",
          style: GoogleFonts.poppins(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 5,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Welcome Back 👋",
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),

                    // Email Field
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Email",
                        labelStyle: GoogleFonts.poppins(),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Password Field
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscureText,
                      decoration: InputDecoration(
                        labelText: "Password",
                        labelStyle: GoogleFonts.poppins(),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(_obscureText
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () =>
                              setState(() => _obscureText = !_obscureText),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                            : Text(
                          "Login",
                          style: GoogleFonts.poppins(fontSize: 16,color: Colors.white),
                        ),
                      ),
                    ),


                    Row(
                      children: [
                        Expanded(child: Divider()),
                        Card(
                          elevation: 0,
                          color: Colors.transparent,
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Text('Or',
                              style: GoogleFonts.poppins(),
                            ),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero
                          ),
                        ),
                        Expanded(child: Divider()),

                      ]
                    ),

                    Container(
                      width: double.maxFinite,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: (){
                          signInWithGoogleUsingFirebase();
                        },
                        icon: Image.asset("assets/google_icon.png",
                          height: 40,
                          width: 40,
                        ),
                        label: Text("Login with Google",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateAccountPage()));
                      },
                      child: Text("Don't have an account? Register",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signInWithGoogleUsingFirebase() async {
    final googleSignIn = GoogleSignIn();
    final auth = FirebaseAuth.instance;
    final usersRef = FirebaseFirestore.instance.collection('users');

    try {
      // 1) Google sign-in
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return; // user cancelled

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 2) Firebase auth
      final userCredential = await auth.signInWithCredential(credential);
      final user = userCredential.user!;
      final uid = user.uid;

      // 3) Check Firestore for existing user
      final doc = await usersRef.doc(uid).get();

      if (doc.exists && doc.data() != null) {
        Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchPage()));
      } else {
        // New user → create minimal profile from Google
        final newUser = AppUser(
          uid: uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
          photoUrl: user.photoURL ?? '',
          about: '',
          gender: '',
          dob: '',
          interests: const [],
        );

        await Provider.of<UserProvider>(context, listen: false)
            .saveUserToFirebase(newUser);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) =>  UpdateProfilePage()),
        );

        print('User added to Firestore: ${newUser.name}');

      }
    } on FirebaseAuthException catch (e) {
      // auth-related errors
      if (context.mounted) {
        print('FirebaseAuthException: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'Google sign-in failed')),
        );
      }
    } catch (e) {
      // anything else
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Google sign-in failed: $e')),
        );
      }
    }
  }
}
