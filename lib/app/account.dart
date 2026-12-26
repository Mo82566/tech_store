// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:tech_store/app/editprofile.dart';
import 'package:tech_store/app/helpcenter.dart';
import 'package:tech_store/storage/data.dart';
import 'package:tech_store/app/favorite.dart';
import 'package:tech_store/orders/myorders.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    var theme = context.watch<Themeapp>().theme.name;
    return Scaffold(
      appBar: AppBar(title: Text("Profile"), centerTitle: true),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Column(
            children: [
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).cardTheme.color,
                ),
                height: 120,
                width: double.infinity,
                child: Row(
                  children: [
                    SizedBox(width: 10),
                    CircleAvatar(
                      backgroundColor: Theme.of(context)
                          .scaffoldBackgroundColor,
                      radius: 45,
                      child: Text(
                        FirebaseAuth.instance.currentUser!.displayName == null
                            ? "User"
                            : FirebaseAuth.instance.currentUser!.displayName ==
                                  ""
                            ? "User"
                            : FirebaseAuth.instance.currentUser!.displayName![0]
                                  .toUpperCase(),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.bodyMedium!.color,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          FirebaseAuth.instance.currentUser?.displayName ==
                                      null ||
                                  FirebaseAuth
                                          .instance
                                          .currentUser
                                          ?.displayName ==
                                      ""
                              ? "User"
                              : "${FirebaseAuth.instance.currentUser?.displayName}",
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "${FirebaseAuth.instance.currentUser?.email}",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Account",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).cardTheme.color,
                ),
                width: double.infinity,
                child: Column(
                  children: [
                    InkWell(
                      onTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Editprofile(),
                          ),
                        );
                        if (mounted) {
                          setState(() {});
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.account_circle_outlined),
                            SizedBox(width: 10),
                            Text(
                              "Manage Profile",
                              style: TextStyle(fontSize: 16),
                            ),
                            Spacer(),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                    Divider(),
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (contextt) => AlertDialog.adaptive(
                            title: Text("Reset Password"),
                            content: Text(
                              "We will send a password reset link to your email. Do you want to continue?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () async {
                                  Navigator.pop(contextt);
                                  try {
                                    await FirebaseAuth.instance
                                        .sendPasswordResetEmail(
                                          email: FirebaseAuth
                                              .instance
                                              .currentUser!
                                              .email!,
                                        );
                                    if (context.mounted) {
                                      Snack.show(
                                        "Check your email",
                                        context,
                                        color: Colors.green,
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      Snack.show("Failed", context);
                                    }
                                  }
                                },
                                child: Text(
                                  "Send",
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(contextt);
                                },
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.lock_outline),
                            SizedBox(width: 10),
                            Text(
                              "Password & Security",
                              style: TextStyle(fontSize: 16),
                            ),
                            Spacer(),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Shopping",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).cardTheme.color,
                ),
                width: double.infinity,
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Myorders()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.receipt_long_outlined),
                            SizedBox(width: 10),
                            Text("My Orders", style: TextStyle(fontSize: 16)),
                            Spacer(),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                    Divider(),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Favorite(
                              onGoHome: () {
                                Navigator.of(context).pop();
                                context.read<NavProvider>().gotto(0);
                              },
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.favorite_border),
                            SizedBox(width: 10),
                            Text("Wishlist", style: TextStyle(fontSize: 16)),
                            Spacer(),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Settings",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).cardTheme.color,
                ),
                width: double.infinity,
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        context.read<Themeapp>().changetheme();
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.contrast),
                            SizedBox(width: 10),
                            Text("Theme", style: TextStyle(fontSize: 16)),
                            Spacer(),
                            Text(theme, style: TextStyle(fontSize: 14)),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                    Divider(),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Helpcenter()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.help_outline),
                            SizedBox(width: 10),
                            Text("Help Center", style: TextStyle(fontSize: 16)),
                            Spacer(),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              MaterialButton(
                minWidth: double.infinity,
                height: 45,
                onPressed: () async {
                  context.read<Favitems>().clearitems();
                  context.read<Cartitems>().clearitem();
                  await FirebaseAuth.instance.signOut();
                  if (context.mounted) {
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil("login", (route) => false);
                  }
                },
                color: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "Logout",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
