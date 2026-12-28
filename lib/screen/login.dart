import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stride/controller/auth.dart';
import 'package:stride/screen/home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();
  bool visible = true;
  String message = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: content(),
    );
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
              SizedBox(height: 30),
              button(),
            ],
          ),
        ),
        if (message.isNotEmpty) snacker(),
      ],
    ),
  );

  Widget form() => Column(
    spacing: 15,
    children: [input(email, '이메일', false), input(pass, '비밀번호', true)],
  );

  Widget snacker() => Positioned(
    left: 20,
    right: 20,
    bottom: 220,
    child: Center(
      child: Container(
        padding: .symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: .circular(8),
        ),
        child: Text(
          message,
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    ),
  );

  Widget button() => GestureDetector(
    onTap: () async {
      message = '';
      if (email.text.isEmpty || pass.text.isEmpty) {
        message = '이메일과 비밀번호를 입력해주세요.';
      } else {
        final response = await AuthController.login(email.text, pass.text);

        if (response != null && response.isNotEmpty) {
          message = response;
          return;
        }

        if (AuthController.user != null && AuthController.token.isNotEmpty)
          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: HomeScreen()),
            ),
            (route) => false,
          );
      }
      setState(() {});
    },
    child: Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: .circular(8),
      ),
      alignment: .center,
      height: 55,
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
      suffixIconConstraints: BoxConstraints(maxWidth: 60),
      suffixIcon: isVisibled
          ? Center(
              child: GestureDetector(
                onTap: () => setState(() {
                  visible = !visible;
                }),
                child: SvgPicture.asset(
                  'assets/visibility${visible ? '-off' : ''}.svg',
                  width: 24,
                  colorFilter: .mode(Colors.grey, BlendMode.srcIn),
                ),
              ),
            )
          : null,
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(8),
        borderSide: BorderSide(color: Colors.black, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(8),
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
