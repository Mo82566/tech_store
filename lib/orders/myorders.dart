import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tech_store/storage/data.dart';

class Myorders extends StatefulWidget {
  const Myorders({super.key});

  @override
  State<Myorders> createState() => _MyordersState();
}

class _MyordersState extends State<Myorders> {
  late Future<List<Map<String, dynamic>>> myorders;
  @override
  void initState() {
    super.initState();
    myorders = Orders().getorders();
  }

  Future<void> refreshorders() async {
    var neworders = Orders().getorders();
    await neworders;
    if (!mounted) return;
    setState(() {
      myorders = neworders;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Orders"), centerTitle: true),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Theme.of(context).cardTheme.color),
        child: SafeArea(
          child: MaterialButton(
            onPressed: () {
              context.read<NavProvider>().gotto(0);
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: Colors.red,
            height: 45,
            minWidth: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home, color: Colors.white, size: 24),
                Text(
                  " Go To Home",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: FutureBuilder(
        future: myorders,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Something went wrong"));
          }
          if (snapshot.data == null || snapshot.data!.isEmpty) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 80,
                  color: Colors.grey[400],
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "No Orders Yet",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          }
          return RefreshIndicator(
            onRefresh: refreshorders,
            child: ListView.builder(
              physics: AlwaysScrollableScrollPhysics(),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, i) {
                var order = snapshot.data![i];
                var products = order['items'] as List;
                var date = (order['date'] as Timestamp).toDate();
                var text = "";
                for (var item in products) {
                  text += "${item['name']}. ";
                }
                return Container(
                  padding: EdgeInsets.all(20),
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(1, 1),
                        color: Colors.grey,
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Order ${i + 1}",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Divider(),
                      Infoorder.info(
                        "Products: $text",
                        Icons.devices,
                        Theme.of(context).colorScheme.onSurface,
                        Theme.of(context).colorScheme.onSurface,
                        FontWeight.bold,
                      ),
                      SizedBox(height: 5),
                      Infoorder.info(
                        "Address: ${order['address']}",
                        Icons.location_on,
                        Theme.of(context).colorScheme.onSurface,
                        Theme.of(context).colorScheme.onSurface,
                        FontWeight.normal,
                      ),
                      SizedBox(height: 5),
                      Infoorder.info(
                        "Payment: ${order['paymentmethod']}",
                        Icons.credit_card,
                        Theme.of(context).colorScheme.onSurface,
                        Theme.of(context).colorScheme.onSurface,
                        FontWeight.normal,
                      ),
                      SizedBox(height: 5),
                      Infoorder.info(
                        "Items: ${(order['items'] as List).length}",
                        Icons.shopping_bag,
                        Theme.of(context).colorScheme.onSurface,
                        Theme.of(context).colorScheme.onSurface,
                        FontWeight.normal,
                      ),
                      SizedBox(height: 5),
                      Infoorder.info(
                        "Date: ${date.day}/${date.month}/${date.year}",
                        Icons.calendar_today_outlined,
                        Theme.of(context).colorScheme.onSurface,
                        Theme.of(context).colorScheme.onSurface,
                        FontWeight.normal,
                      ),
                      SizedBox(height: 5),
                      Infoorder.info(
                        "Total: ${order['total']}",
                        Icons.attach_money,
                        Colors.red,
                        Colors.red,
                        FontWeight.bold,
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
