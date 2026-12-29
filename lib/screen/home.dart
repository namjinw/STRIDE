import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stride/controller/product.dart';
import 'package:stride/model/product.dart';
import 'package:stride/screen/edit.dart';
import 'package:stride/screen/register.dart';
import 'package:stride/screen/widget/snack.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int count = 0;
  String message = '';

  List<Product> get products => ProductController.products;

  @override
  void initState() {
    super.initState();
    count = products.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      backgroundColor: Colors.white,
      body: content(),
      floatingActionButton: FloatingActionButton(
        key: ValueKey('register'),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            CupertinoPageRoute(builder: (context) => RegisterScreen(),),
          );

          if (result != null) {
            await ProductController.getProducts();
            count = products.length;
            message = result;
            setState(() {});
            await Future.delayed(Duration(seconds: 2));
            message = '';
            setState(() {});
          }
        },
        shape: RoundedRectangleBorder(borderRadius: .circular(60)),
        elevation: 0,
        backgroundColor: Colors.black,
        child: Center(child: Icon(Icons.add, size: 30, color: Colors.white)),
      ),
    );
  }

  Widget content() => SafeArea(
    child: Stack(
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(height: 12),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: Text(
                '총 $count개',
                style: TextStyle(color: Colors.black.withAlpha(100), fontSize: 15),
              ),
            ),
            SizedBox(height: 5),
            Expanded(
              child: ListView.builder(
                key: ValueKey('list-scroll'),
                itemBuilder: (context, index) => item(products[index]),
                itemCount: products.length,
                itemExtent: 90,
              ),
            ),
          ],
        ),
        if (message.isNotEmpty) Snack(message: message, left: 20, right: 20, bottom: 150)
      ],
    ),
  );

  Widget item(Product p) => GestureDetector(
    onTap: () async {
      final result = await Navigator.push(
        context,
        CupertinoPageRoute(
          builder: (context) => EditScreen(
            id: p.id,
            name: p.name,
            price: p.price.toString(),
            stock: p.stock.toString(),
          ),
        ),
      );

      if (result != null) {
        await ProductController.getProducts();
        count = products.length;
        message = result;
        setState(() {});
        await Future.delayed(Duration(seconds: 2));
        message = '';
        setState(() {});
      }
    },
    child: Container(
      padding: .symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        border: .fromLTRB(
          bottom: BorderSide(color: Colors.black.withAlpha(20), width: 1),
        ),
      ),
      child: Row(
        spacing: 12,
        children: [
          ClipRRect(
            borderRadius: .circular(18),
            child: Image.network(p.image, width: 80),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .center,
              children: [
                Text(p.name, style: TextStyle(fontSize: 17, fontWeight: .bold)),
                Text(
                  '${NumberFormat('₩###,###').format(p.price)}',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          Text(
            '재고 ${p.stock}개',
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
        ],
      ),
    ),
  );

  AppBar appBar() => AppBar(
    backgroundColor: Colors.white,
    title: Text('상품 관리', style: TextStyle(fontSize: 24, fontWeight: .w600)),
    bottom: PreferredSize(
      preferredSize: Size(double.infinity, 1),
      child: Divider(height: 1, color: Colors.black.withAlpha(30)),
    ),
  );
}
