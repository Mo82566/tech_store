// ignore_for_file: strict_top_level_inference, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_store/app/productdetails.dart';
import 'package:tech_store/storage/products.dart';

class Favitems extends ChangeNotifier {
  List<Product> items = [];

  var info = Favorititems();

  void additem(Product item) {
    if (items.any((element) => element.id == (item.id))) {
      return;
    } else {
      items.add(item);
      info.additem(item.id);
      notifyListeners();
    }
  }

  void removeitem(Product item) {
    items.removeWhere((element) => element.id == item.id);
    info.deleteitem(item.id);
    notifyListeners();
  }

  Future<void> getfavorititem() async {
    items.clear();
    var favs = await info.getfavitem();
    for (var fav in favs) {
      var product = Allitems.items.firstWhere((p) => p.id == fav['id']);
      items.add(product);
    }
    notifyListeners();
  }

  void clearitems() {
    items.clear();
    notifyListeners();
  }
}
/////////////////////////////////////////////////////

class Cartitem {
  Product product;
  int quantity;
  Cartitem({required this.product, required this.quantity});
}
/////////////////////////////////////////////////////

class Cartitems extends ChangeNotifier {
  List<Cartitem> items = [];
  var info = Itemscart();
  void addtocart(Product products, int q) {
    final index = items.indexWhere((e) => e.product.id == products.id);
    if (index != -1) {
      items[index].quantity += q;
    } else {
      items.add(Cartitem(product: products, quantity: q));
    }
    final newindex = items.indexWhere((e) => e.product.id == products.id);
    info.additem(products.id, items[newindex].quantity);
    notifyListeners();
  }

  void increase(int index) {
    items[index].quantity++;
    info.additem(items[index].product.id, items[index].quantity);
    notifyListeners();
  }

  void decrease(int index) {
    if (items[index].quantity > 1) {
      items[index].quantity--;
      info.additem(items[index].product.id, items[index].quantity);
      notifyListeners();
    }
  }

  void delete(int index) {
    info.deleteitem(items[index].product.id);
    items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    info.clearcart();
    items.clear();
    notifyListeners();
  }

  void clearitem() {
    items.clear();
    notifyListeners();
  }

  Future<void> getcartitem() async {
    items.clear();
    var carts = await info.getcartitem();
    for (var cart in carts) {
      var product = Allitems.items.firstWhere((p) => p.id == cart['id']);
      items.add(Cartitem(product: product, quantity: cart['quantity']));
    }
    notifyListeners();
  }

  int get subtotal {
    int sum = 0;
    for (var item in items) {
      sum += (item.product.price) * (item.quantity);
    }
    return sum;
  }

  int get delivery {
    if (items.isEmpty) {
      return 0;
    } else {
      return 50;
    }
  }

  int get tax {
    return (subtotal ~/ 20);
  }

  int get total {
    return (subtotal + delivery + tax);
  }
}
/////////////////////////////////////////////////////

class NavProvider extends ChangeNotifier {
  int currentindex = 0;
  String categoryname = "All";
  void gotto(int index) {
    currentindex = index;
    notifyListeners();
  }

  void changecategory(String name) {
    if (categoryname == name) {
      categoryname = "All";
    } else {
      categoryname = name;
    }
    notifyListeners();
  }

  void category(String name) {
    categoryname = name;
    currentindex = 1;
    notifyListeners();
  }
}
/////////////////////////////////////////////////////

class Snack {
  static void show(
    String text,
    BuildContext context, {
    Color color = Colors.red,
  }) {
    if (context.mounted == false) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
/////////////////////////////////////////////////////

class Orders {
  var data = FirebaseFirestore.instance;

  Future<bool> placeorder(
    String location,
    String method,
    int total,
    List<Map<String, dynamic>> items,
  ) async {
    var user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return false;
    }
    Map<String, dynamic> order = {
      'userid': user.uid,
      'address': location,
      'paymentmethod': method,
      'total': total,
      'items': items,
      'date': FieldValue.serverTimestamp(),
    };

    try {
      await data.collection('orders').add(order);
      return true;
    } catch (e) {
      print("the erorr is ============= $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getorders() async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return [];
    }
    var snapshot = await data
        .collection('orders')
        .where('userid', isEqualTo: user.uid)
        .get();

    return snapshot.docs.map((doc) => doc.data()).toList();
  }
}
/////////////////////////////////////////////////////

class Infoorder {
  static Widget info(
    String text,
    IconData icon,
    Color color,
    Color color2,
    FontWeight weight,
  ) {
    return Row(
      children: [
        Icon(icon, size: 24, color: color2),
        SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: weight, color: color, fontSize: 18),
          ),
        ),
      ],
    );
  }
}
/////////////////////////////////////////////////////

class Favorititems {
  var data = FirebaseFirestore.instance;

  Future<bool> additem(String id) async {
    var user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return false;
    }
    Map<String, dynamic> item = {'id': id};
    try {
      await data
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .doc(id)
          .set(item);
      return true;
    } catch (e) {
      print("the erorr is ============= $e");
      return false;
    }
  }

  Future<bool> deleteitem(String id) async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return false;
    }
    try {
      await data
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .doc(id)
          .delete();
      return true;
    } catch (e) {
      print("the erorr is ============= $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getfavitem() async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return [];
    }
    try {
      var snapshot = await data
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .get();
      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      print("the erorr is ============= $e");
    }
    return [];
  }
}

/////////////////////////////////////////////////////
class Itemscart {
  var data = FirebaseFirestore.instance;

  Future<bool> additem(String id, int quantity) async {
    var user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return false;
    }
    Map<String, dynamic> item = {'id': id, 'quantity': quantity};
    try {
      await data
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .doc(id)
          .set(item);
      return true;
    } catch (e) {
      print("the erorr is ============= $e");
      return false;
    }
  }

  Future<bool> deleteitem(String id) async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return false;
    }
    try {
      await data
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .doc(id)
          .delete();
      return true;
    } catch (e) {
      print("the erorr is ============= $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getcartitem() async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return [];
    }
    try {
      var snapshot = await data
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .get();
      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      print("the erorr is ============= $e");
    }
    return [];
  }

  Future<bool> clearcart() async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return false;
    }
    try {
      var snapshot = await data
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }

      return true;
    } catch (e) {
      print("the erorr is ============= $e");
      return false;
    }
  }
}
/////////////////////////////////////////////////////

class Search extends SearchDelegate {
  List<Product> get filter {
    List<Product> list;
    list = Allitems.items
        .where(
          (element) => element.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
    return list;
  }

  Widget get showfilter {
    if (filter.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_outlined, size: 100, color: Colors.grey[400]),
          SizedBox(height: 10),
          Center(
            child: Text(
              "No products found",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      );
    } else {
      return ListView.builder(
        itemCount: filter.length,
        itemBuilder: (context, i) {
          return ListTile(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => Productdetails(product: filter[i]),
                ),
              );
            },
            leading: Image.asset(filter[i].image, height: 60, width: 60),
            title: Text(
              filter[i].name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Text(
              "\$${filter[i].price}",
              style: TextStyle(
                color: Colors.red[400],
                fontWeight: FontWeight.normal,
                fontSize: 16,
              ),
            ),
          );
        },
      );
    }
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }

  @override
  String? get searchFieldLabel => "Search products";

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return showfilter;
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return showfilter;
  }
}

/////////////////////////////////////////////////////
class Themeapp extends ChangeNotifier {
  late ThemeMode theme;
  Themeapp(bool isd) {
    if (isd == true) {
      theme = ThemeMode.dark;
    } else {
      theme = ThemeMode.light;
    }
  }
  void changetheme() async {
    if (theme.isDark) {
      theme = ThemeMode.light;
    } else {
      theme = ThemeMode.dark;
    }
    notifyListeners();
    var pref = await SharedPreferences.getInstance();
    await pref.setBool("isdark", theme.isDark);
  }
}
/////////////////////////////////////////////////////

class Userdata {
  Future<bool> saveprofile(String name, String mobile, String birthday) async {
    try {
      var id = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance.collection("users").doc(id).set({
        "name": name,
        "mobile": mobile,
        "birthday": birthday,
      }, SetOptions(merge: true));
      await FirebaseAuth.instance.currentUser!.updateDisplayName(name);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, dynamic>?> getuserdata() async {
    try {
      var id = FirebaseAuth.instance.currentUser!.uid;
      var doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(id)
          .get();
      return doc.data();
    } catch (e) {
      return null;
    }
  }
}

/////////////////////////////////////////////////////
class Help {
  static Widget help(String q, String a) {
    return ExpansionTile(
      title: Text(
        q,
        style: TextStyle(
          color: Colors.red,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            a,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
          ),
        ),
      ],
    );
  }
}
