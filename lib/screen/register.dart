import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stride/controller/product.dart';
import 'package:stride/screen/widget/snack.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController stock = TextEditingController();
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  String message = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      backgroundColor: Colors.white,
      body: content(),
    );
  }

  Widget content() => SafeArea(
    child: Stack(
      children: [
        Padding(
          padding: .symmetric(horizontal: 20, vertical: 25),
          child: Column(
            crossAxisAlignment: .start,
            mainAxisAlignment: .spaceBetween,
            children: [
              Column(
                spacing: 12,
                children: [
                  input(name, '상품명', 'name'),
                  input(
                    price,
                    '가격',
                    'price',
                    format: [FilteringTextInputFormatter.digitsOnly],
                  ),
                  input(
                    stock,
                    '재고',
                    'stock',
                    format: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ],
              ),
              button(),
            ],
          ),
        ),
        if (message.isNotEmpty)
          Snack(message: message, left: 22, right: 22, bottom: 120),
      ],
    ),
  );

  Widget button() => GestureDetector(
    key: ValueKey('register-button'),
    onTap: () async {
      message = '';
      String n = name.text.trim();
      int p = int.tryParse(price.text) ?? 0;
      int s = int.tryParse(stock.text) ?? 0;

      if (n.isEmpty) {
        message = '상품명을 입력해 주세요.';
      } else if (n.length > 30) {
        message = '상품명은 30자 이하로 입력해 주세요.';
      } else if (price.text.isEmpty || p < 1) {
        message = '가격을 1원 이상 입력해 주세요.';
      } else if (stock.text.isEmpty || s < 0) {
        message = '재고를 0개 이상 입력해 주세요.';
      } else {
        final response = await ProductController.registerProduct(
          name.text,
          p,
          s,
        );

        if (response == null) {
          Navigator.pop(context, '상품을 등록했습니다.');
        } else {
          message = response;
        }
      }
      setState(() {});
    },
    child: Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: .circular(12),
      ),
      alignment: .center,
      child: Text(
        '등록',
        style: TextStyle(fontSize: 17, fontWeight: .bold, color: Colors.white),
      ),
    ),
  );

  Widget input(controller, label, String key, {format = null}) => TextFormField(
    key: ValueKey(key),
    controller: controller,
    inputFormatters: format,
    decoration: InputDecoration(
      border: .none,
      hintText: label,
      hintStyle: TextStyle(color: Colors.black.withAlpha(120)),
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(10),
        borderSide: BorderSide(color: Colors.black.withAlpha(40), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(12),
        borderSide: BorderSide(color: Colors.black, width: 1),
      ),
    ),
  );

  AppBar appBar() => AppBar(
    backgroundColor: Colors.white,
    leading: Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: BackButton(
        color: Colors.black,
        onPressed: () => Navigator.pop(context),
      ),
    ),
    leadingWidth: 40,
    title: Text('상품 등록', style: TextStyle(fontSize: 24, fontWeight: .w600)),
    bottom: PreferredSize(
      preferredSize: Size(double.infinity, 1),
      child: Divider(height: 1, color: Colors.black.withAlpha(30)),
    ),
  );
}
