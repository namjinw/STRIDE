import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: content(),
    );
  }
  
  Widget content() => SizedBox.expand(
    child: Padding(
      padding: .symmetric(horizontal: 25),
      child: Column(
        children: [
          SizedBox(height: 120,),
          Image.asset('assets/logo_horizontal.png', width: 220,)
        ],
      ),
    ),
  );
}
