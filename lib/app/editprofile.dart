import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tech_store/storage/data.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  Future<void> loaddata() async {
    Userdata userdata = Userdata();
    var data = await userdata.getuserdata();
    if (!mounted || data == null) {
      return;
    }
    name.text = data['name'] ?? "";
    phone.text = data['mobile'] ?? "";
    birthday.text = data['birthday'] ?? "";
    setState(() {});
  }

  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController birthday = TextEditingController();
  GlobalKey<FormState> globalKey = GlobalKey();
  String email = FirebaseAuth.instance.currentUser!.email.toString();

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    birthday.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    loaddata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Profile"), centerTitle: true),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Theme.of(context).cardTheme.color),
        child: SafeArea(
          child: MaterialButton(
            minWidth: double.infinity,
            height: 45,
            onPressed: () async {
              if (globalKey.currentState!.validate()) {
                Userdata userdata = Userdata();
                bool check = await userdata.saveprofile(
                  name.text.trim(),
                  phone.text,
                  birthday.text,
                );
                if (!context.mounted) {
                  return;
                }
                if (check) {
                  Snack.show(
                    "Profile updated successfully.",
                    context,
                    color: Colors.green,
                  );
                } else {
                  Snack.show(
                    "Couldn't save your profile. Please try again.",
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
              "Save",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                CircleAvatar(
                  backgroundColor: Theme.of(context).cardTheme.color,
                  radius: 50,
                  child: Text(
                    name.text.trim() == ""
                        ? "User"
                        : name.text.trim()[0].toUpperCase(),
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyMedium!.color,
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
                  readOnly: true,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withValues(alpha: 0.2),
                    hintText: email,
                    prefixIcon: Icon(Icons.lock),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Colors.grey.withValues(alpha: 0.2),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Colors.grey.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text("Name", style: TextStyle(fontSize: 17)),
                ),
                SizedBox(height: 10),
                TextFormField(
                  onChanged: (value) {
                    setState(() {});
                  },
                  controller: name,
                  keyboardType: TextInputType.name,
                  maxLength: 30,
                  validator: (value) {
                    final namevalue = value?.trim() ?? '';
                    if (namevalue.isEmpty) {
                      return "This field is required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    counterText: "",
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    hintText: "Ex. Mohamed Maher",
                    prefixIcon: Icon(Icons.person),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text("Mobile Number", style: TextStyle(fontSize: 17)),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  maxLength: 11,
                  validator: (value) {
                    final phonevalue = value?.trim() ?? '';
                    if (phonevalue.isEmpty) {
                      return "This field is required";
                    } else if (phonevalue.length != 11 ||
                        !phonevalue.startsWith("01")) {
                      return "Enter a valid 11-digit number starting with 01";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    counterText: "",
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    hintText: "01012345678",
                    prefixIcon: Icon(Icons.phone),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text("Birthday Date", style: TextStyle(fontSize: 17)),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: birthday,
                  readOnly: true,
                  onTap: () async {
                    DateTime? time;
                    time = await showDatePicker(
                      context: context,
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                      initialDate: DateTime(2003, 10, 15),
                    );
                    if (time != null) {
                      birthday.text = "${time.day}/${time.month}/${time.year}";
                    }
                  },
                  validator: (value) {
                    final birthdaydate = value?.trim() ?? '';
                    if (birthdaydate.isEmpty) {
                      return "This field is required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    hintText: "Select your birthday",
                    prefixIcon: Icon(Icons.date_range_outlined),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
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
