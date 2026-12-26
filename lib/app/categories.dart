import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tech_store/storage/data.dart';
import 'package:tech_store/app/productdetails.dart';
import 'package:tech_store/storage/products.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    String categoryname = context.watch<NavProvider>().categoryname;
    final items = Allitems.items;
    List<Product> filteredItems = categoryname == "All"
        ? items
        : items.where((element) => categoryname == element.category).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("Categories"),
        actions: [
          Container(
            padding: EdgeInsets.only(right: 15),
            child: IconButton(
              onPressed: () {
                showSearch(context: context, delegate: Search());
              },
              icon: Icon(Icons.search_rounded, size: 30),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 55,
            child: ListView.builder(
              itemCount: Categoryitmes.category.length,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 4),
              itemBuilder: (context, i) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 7, horizontal: 4),
                  child: MaterialButton(
                    onPressed: () {
                      context.read<NavProvider>().category(
                        Categoryitmes.category[i]['name'],
                      );
                    },
                    color: categoryname == Categoryitmes.category[i]['name']
                        ? Colors.red[700]
                        : Colors.grey[900],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      Categoryitmes.category[i]['name'],
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 230,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: filteredItems.length,
                itemBuilder: (context, i) {
                  final item = filteredItems[i];
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => Productdetails(product: item),
                        ),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.only(top: 5),
                            width: double.infinity,
                            child: Image.asset(
                              item.image,
                              fit: BoxFit.contain,
                              height: 120,
                              width: 120,
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 3),
                          Container(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "\$${item.price}",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.red[400],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 3),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              children: [
                                Text(
                                  item.rating,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.orange[400],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  item.rate,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "(${item.reviews})",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
