import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stride/screen/widget/snack.dart';

import '../controller/product.dart';

class EditScreen extends StatefulWidget {
  final int id;
  final String name;
  final String price;
  final String stock;

  const EditScreen({
    super.key,
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
  });

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController stock = TextEditingController();
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  String message = '';

  @override
  void initState() {
    super.initState();
    name.text = widget.name;
    price.text = widget.price;
    stock.text = widget.stock;
  }

  Future<void> delete() async {
    final result = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: OutlineInputBorder(
          borderRadius: .circular(14),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        contentPadding: .only(left: 20, top: 20),
        actionsPadding: .symmetric(horizontal: 25, vertical: 20),
        backgroundColor: Colors.white,
        content: Text('상품을 삭제할까요?', style: TextStyle(fontSize: 17)),
        actions: [
          GestureDetector(
            key: ValueKey('취소'),
            onTap: () => Navigator.pop(context),
            child: Text(
              '취소',
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
          ),
          SizedBox(width: 10),
          GestureDetector(
            onTap: () async {
              final response = await ProductController.deleteProduct(widget.id);

              if (response != null) {
                message = response;
                Navigator.pop(context);
              } else {
                Navigator.pop(context, true);
              }
              setState(() {});
            },
            child: Text(
              '삭제',
              key: ValueKey('삭제'),
              style: TextStyle(
                color: Colors.red,
                fontSize: 16,
                fontWeight: .bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (result == true) {
      Navigator.pop(context, '상품을 삭제했습니다.');
    }
  }

  Future<void> update() async {
    message = '';
    String n = name.text.trim();
    int p = int.parse(price.text);
    int s = int.parse(stock.text);

    if (n.isEmpty) {
      message = '상품명을 입력해 주세요.';
    } else if (n.length > 30) {
      message = '상품명은 30자 이하로 입력해 주세요.';
    } else if (price.text.isEmpty || p < 1) {
      message = '가격을 1원 이상 입력해 주세요.';
    } else if (stock.text.isEmpty || s < 0) {
      message = '재고를 0개 이상 입력해 주세요.';
    } else {
      final response = await ProductController.updateProduct(
        widget.id,
        name.text,
        p,
        s,
      );

      if (response == null) {
        Navigator.pop(context, '상품을 수정했습니다.');
      } else {
        message = response;
      }
    }
    setState(() {});
  }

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
                  input(name, '상품명', 'edit-name'),
                  input(
                    price,
                    '가격',
                    'edit-price',
                    format: [FilteringTextInputFormatter.digitsOnly],
                  ),
                  input(
                    stock,
                    '재고',
                    'edit-stock',
                    format: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ],
              ),
              Column(
                spacing: 12,
                children: [
                  button(delete, '삭제', 'remove', false),
                  button(update, '등록', 'edit', true),
                ],
              ),
            ],
          ),
        ),
        if (message.isNotEmpty)
          Snack(message: message, left: 22, right: 22, bottom: 200),
      ],
    ),
  );

  Widget button(ontap, text, String key, isUpdate) => GestureDetector(
    key: ValueKey(key),
    onTap: ontap,
    child: Container(
      height: 55,
      decoration: BoxDecoration(
        color: isUpdate ? Colors.black : Colors.white,
        borderRadius: .circular(10),
        border: Border.all(
          color: isUpdate ? Colors.black : Colors.red,
          width: 1,
        ),
      ),
      alignment: .center,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: .bold,
          color: isUpdate ? Colors.white : Colors.red,
        ),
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
    title: Text('상품 수정', style: TextStyle(fontSize: 24, fontWeight: .w600)),
    bottom: PreferredSize(
      preferredSize: Size(double.infinity, 1),
      child: Divider(height: 1, color: Colors.black.withAlpha(30)),
    ),
  );
}
