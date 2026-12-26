// ignore_for_file: prefer_is_empty

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tech_store/app/account.dart';
import 'package:tech_store/app/cart.dart';
import 'package:tech_store/app/categories.dart';
import 'package:tech_store/storage/data.dart';
import 'package:tech_store/app/favorite.dart';
import 'package:tech_store/app/home.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  @override
  void initState() {
    super.initState();
    context.read<Favitems>().getfavorititem();
    context.read<Cartitems>().getcartitem();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavProvider>();
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          context.read<NavProvider>().gotto(value);
        },
        type: BottomNavigationBarType.fixed,
        currentIndex: prov.currentindex,
        showUnselectedLabels: true,
        selectedItemColor: Colors.red[400],
        selectedLabelStyle: TextStyle(fontSize: 13),
        unselectedLabelStyle: TextStyle(fontSize: 13),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: "Favorite",
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text(context.watch<Cartitems>().items.length.toString()),
              isLabelVisible: context.watch<Cartitems>().items.length > 0,
              child: Icon(Icons.shopping_cart_outlined),
            ),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "Account",
          ),
        ],
      ),
      body: IndexedStack(
        index: context.watch<NavProvider>().currentindex,
        children: [
          Home(),
          Categories(),
          Favorite(
            onGoHome: () {
              context.read<NavProvider>().gotto(0);
            },
          ),
          Cart(
            onGoHome: () {
              context.read<NavProvider>().gotto(0);
            },
          ),
          Account(),
        ],
      ),
    );
  }
}
