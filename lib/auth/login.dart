// ignore_for_file: await_only_futures, unnecessary_nullable_for_final_variable_declarations, use_build_context_synchronously, avoid_print, deprecated_member_use, avoid_unnecessary_containers

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tech_store/storage/data.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool show = true;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> globalKey = GlobalKey();

  @override
  void dispose() {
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
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "Sign In",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "Hi! Welcome back, you've been missed.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                SizedBox(height: 20),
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
                SizedBox(height: 5),
                InkWell(
                  onTap: () async {
                    if (email.text.trim().isEmpty) {
                      Snack.show(
                        "Please enter your email address first.",
                        context,
                      );
                    } else {
                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(
                          email: email.text.trim(),
                        );
                        Snack.show(
                          "Password reset email sent successfully. Please check your inbox to reset your password.",
                          context,
                          color: Colors.green,
                        );
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
                          Snack.show("No user found for that email.", context);
                        } else if (e.code == 'invalid-email') {
                          Snack.show("Invalid Email.", context);
                        } else if (e.code == 'network-request-failed') {
                          Snack.show(
                            "No internet connection. Please check your network and try again.",
                            context,
                          );
                        } else {
                          Snack.show(
                            "Unable to send password reset email. Please try again later.",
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
                  child: Container(
                    alignment: Alignment.topRight,
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.red[400],
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 25),
                MaterialButton(
                  minWidth: double.infinity,
                  height: 50,
                  onPressed: () async {
                    if (globalKey.currentState!.validate()) {
                      try {
                        await FirebaseAuth.instance.signInWithEmailAndPassword(
                          email: email.text.trim(),
                          password: password.text,
                        );
                        if (mounted == false) {
                          return;
                        }
                        Navigator.of(context)
                            .pushNamedAndRemoveUntil("home", (route) => false);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
                          Snack.show("No user found for that email.", context);
                        } else if (e.code == 'wrong-password') {
                          Snack.show(
                            "Wrong password provided for that user.",
                            context,
                          );
                        } else if (e.code == 'network-request-failed') {
                          Snack.show(
                            "No internet connection. Please check your network and try again.",
                            context,
                          );
                        } else {
                          Snack.show("Invalid email or password.", context);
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
                    "Sign In",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Divider(color: Colors.grey)),
                    SizedBox(width: 10),
                    Text(
                      "Or sign in with",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: Divider(color: Colors.grey)),
                  ],
                ),
                SizedBox(height: 25),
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
                            "Google sign-in failed or was cancelled. Please try again.",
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
                        .pushNamedAndRemoveUntil("signup", (route) => false);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        " Sign Up",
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
