import 'package:material_ui/material_ui.dart';
import 'package:stride/controller/auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();
  bool visible = false;
  String message = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: content());
  }

  Widget content() => SizedBox.expand(
    child: Stack(
      children: [
        Padding(
          padding: .symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 120),
              title(),
              SizedBox(height: 30),
              form(),
            ],
          ),
        ),
        if (message.isNotEmpty) snacker()
      ],
    ),
  );

  Widget form() =>
      Column(children: [input(email, '이메일', false), input(pass, '비밀번호', true)]);

  Widget snacker() => Positioned(
    left: 20,
    right: 20,
    bottom: 200,
    child: Center(
      child: Container(
        padding: .symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: .circular(10),
        ),
        child: Text(message, style: TextStyle(color: Colors.white),),
      ),
    ),
  );

  Widget button() => GestureDetector(
    onTap: () async {
      message = '';
      if (email.text.isEmpty || pass.text.isEmpty) {
        message = '이메일 또는 비밀번호를 입력해주세요.';
      } else {
        final response = await AuthController.login(email.text, pass.text);
      }
      setState(() {});
    },
    child: Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: .circular(12),
      ),
      alignment: .center,
      height: 60,
      child: Text('로그인', style: TextStyle(color: Colors.white, fontSize: 16)),
    ),
  );

  Widget input(controller, label, isVisibled) => TextFormField(
    controller: controller,
    style: TextStyle(fontSize: 16),
    obscureText: isVisibled ? visible : false,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white,
      border: .none,
      hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
      hintText: label,
      suffixIcon: isVisibled
          ? GestureDetector(
              onTap: () => setState(() {
                visible = !visible;
              }),
            )
          : null,
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(12),
        borderSide: BorderSide(color: Colors.black, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(12),
        borderSide: BorderSide(color: Colors.grey, width: 1),
      ),
    ),
  );

  Widget title() => Column(
    crossAxisAlignment: .start,
    children: [
      Image.asset('assets/logo_horizontal.png', width: 300),
      Text('움직이는 모든 순간', style: TextStyle(color: Colors.grey, fontSize: 16)),
    ],
  );
}
