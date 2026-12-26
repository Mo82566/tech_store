// ignore_for_file: deprecated_member_use, await_only_futures, body_might_complete_normally_nullable, unnecessary_nullable_for_final_variable_declarations, unused_element, use_build_context_synchronously, unused_local_variable, avoid_print, avoid_unnecessary_containers

import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tech_store/storage/data.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool show = true;
  bool check = false;
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> globalKey = GlobalKey();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<UserCredential?> signinwithgoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
          .authenticate();
      if (googleUser == null) {
        return null;
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      if (googleAuth.idToken == null) {
        return null;
      }
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      return await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      print("Google Sign In Error: $e");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 60, left: 25, right: 25),
        child: SingleChildScrollView(
          child: Form(
            key: globalKey,
            child: Column(
              children: [
                Center(
                  child: Text(
                    "Create Account",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "Fill your information below or sign up with your social account.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text("Name", style: TextStyle(fontSize: 17)),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: name,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    final emailValue = value?.trim() ?? '';
                    if (emailValue.isEmpty) {
                      return "This field is required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    hintText: "Ex. Mohamed Maher",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text("Email", style: TextStyle(fontSize: 17)),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final emailValue = value?.trim() ?? '';
                    if (emailValue.isEmpty) {
                      return "This field is required";
                    }
                    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                    if (!emailPattern.hasMatch(emailValue)) {
                      return "Please enter a valid email address.";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    hintText: "example@gmail.com",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text("Password", style: TextStyle(fontSize: 17)),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: password,
                  obscureText: show,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "This field is required";
                    } else if (value.trim().length < 8) {
                      return "Password must be at least 8 characters long.";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          show = !show;
                        });
                      },
                      icon: Icon(
                        show == false ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    hintText: "***************",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: check,
                      onChanged: (value) {
                        setState(() {
                          check = !check;
                        });
                      },
                      checkColor: Colors.white,
                      activeColor: Colors.red,
                    ),
                    Container(
                      child: Text(
                        "I agree to the ",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                    Container(
                      child: Text(
                        "Terms & Conditions",
                        style: TextStyle(
                          color: Colors.red[400],
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                MaterialButton(
                  minWidth: double.infinity,
                  height: 50,
                  onPressed: () async {
                    if (globalKey.currentState!.validate()) {
                      if (check == false) {
                        Snack.show(
                          "Please agree to the Terms & Conditions",
                          context,
                        );
                        return;
                      }
                      try {
                        var credential = await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: email.text.trim(),
                              password: password.text,
                            );
                        await credential.user!.updateDisplayName(
                          name.text.trim(),
                        );
                        if (mounted == false) {
                          return;
                        }
                        Navigator.of(
                          context,
                        ).pushNamedAndRemoveUntil("login", ((route) => false));
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          Snack.show(
                            "The password provided is too weak.",
                            context,
                          );
                        } else if (e.code == 'email-already-in-use') {
                          Snack.show(
                            "The account already exists for that email.",
                            context,
                          );
                        } else if (e.code == 'network-request-failed') {
                          Snack.show(
                            "No internet connection. Please check your network and try again",
                            context,
                          );
                        } else {
                          Snack.show(
                            "Sign up failed. Please try again.",
                            context,
                          );
                        }
                      } catch (e) {
                        print(e);
                        Snack.show(
                          "Something went wrong. Please try again",
                          context,
                        );
                      }
                    }
                  },
                  color: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Divider(color: Colors.grey)),
                    SizedBox(width: 10),
                    Text(
                      "Or sign up with",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: Divider(color: Colors.grey)),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Snack.show(
                          "Apple Sign-In: Coming soon.",
                          context,
                          color: Colors.black87,
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 65,
                        width: 65,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Image.asset(
                            "images/logoapple.jpg",
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    InkWell(
                      onTap: () async {
                        UserCredential? userCredential =
                            await signinwithgoogle();
                        if (mounted == false) {
                          return;
                        }
                        if (userCredential != null) {
                          Navigator.of(
                            context,
                          ).pushNamedAndRemoveUntil("home", (route) => false);
                        } else {
                          Snack.show(
                            "Google sign-up failed or was cancelled. Please try again.",
                            context,
                          );
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 65,
                        width: 65,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(5),
                          child: Image.asset(
                            "images/google2.png",
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    InkWell(
                      onTap: () {
                        Snack.show(
                          "Facebook Sign-In: Coming soon.",
                          context,
                          color: const Color(0xFF1877F2),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 65,
                        width: 65,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Image.asset(
                            "images/face.png",
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil("login", (route) => false);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        " Sign In",
                        style: TextStyle(color: Colors.red[400], fontSize: 14),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
