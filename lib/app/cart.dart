import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tech_store/orders/checkout.dart';
import 'package:tech_store/storage/data.dart';

class Cart extends StatefulWidget {
  final VoidCallback onGoHome;
  const Cart({super.key, required this.onGoHome});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Your Cart"), centerTitle: true),
      body: Consumer<Cartitems>(
        builder: (context, cartitem, child) {
          final count = cartitem.items.length;
          if (cartitem.items.isEmpty) {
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
                    "Your Cart is Empty",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 10),
                MaterialButton(
                  onPressed: () {
                    widget.onGoHome();
                  },
                  color: Colors.red,
                  height: 45,
                  minWidth: 220,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    "Go To Home",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            );
          } else {
            return Container(
              padding: EdgeInsets.only(left: 20, right: 20),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 5),
                      itemCount: count,
                      itemBuilder: (context, i) {
                        final item = cartitem.items[i];
                        return Container(
                          margin: EdgeInsets.only(bottom: 15),
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          height: 180,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Theme.of(context).cardTheme.color,
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                item.product.image,
                                fit: BoxFit.contain,
                                height: 140,
                                width: 120,
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      item.product.short,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    Text(
                                      '\$${item.product.price}',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: 40,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            border: Border.all(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              IconButton(
                                                padding: EdgeInsets.all(0),
                                                constraints: BoxConstraints(),
                                                onPressed: () {
                                                  cartitem.decrease(i);
                                                },
                                                icon: Icon(Icons.remove),
                                                iconSize: 20,
                                              ),
                                              Text(
                                                '${item.quantity}',
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              IconButton(
                                                padding: EdgeInsets.all(0),
                                                constraints: BoxConstraints(),
                                                onPressed: () {
                                                  cartitem.increase(i);
                                                },
                                                icon: Icon(Icons.add),
                                                iconSize: 20,
                                              ),
                                            ],
                                          ),
                                        ),
                                        IconButton(
                                          constraints: BoxConstraints(),
                                          onPressed: () {
                                            cartitem.delete(i);
                                          },
                                          icon: Icon(
                                            Icons.delete_outline_outlined,
                                            size: 24,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Theme.of(context).cardTheme.color,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Subtotal", style: TextStyle(fontSize: 18)),
                            Text(
                              "\$${cartitem.subtotal}",
                              style: TextStyle(color: Colors.red, fontSize: 18),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Delivery", style: TextStyle(fontSize: 18)),
                            Text(
                              "\$${cartitem.delivery}",
                              style: TextStyle(color: Colors.red, fontSize: 18),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Tax", style: TextStyle(fontSize: 18)),
                            Text(
                              "\$${cartitem.tax}",
                              style: TextStyle(color: Colors.red, fontSize: 18),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Total",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "\$${cartitem.total}",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  MaterialButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Checkout()),
                      );
                    },
                    color: Colors.red,
                    height: 45,
                    minWidth: double.infinity,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      "Checkout",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
