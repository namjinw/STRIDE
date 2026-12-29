import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:stride/main.dart' as app;

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  testWidgets('FORM 1.1: APPLICATION INTEGRATION TEST CASE', (tester) async {
    print('[STEP No.1] 애플리케이션 실행');
    app.main();
    await tester.pumpAndSettle();

    print('[STEP No.2] 로그인" 버튼 클릭');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(ValueKey('email')), 'test@stride.kr');
    await tester.enterText(find.byKey(ValueKey('password')), 'Test1234!');
    await tester.tap(find.byKey(ValueKey('login')));
    await tester.pumpAndSettle();
  },);
}