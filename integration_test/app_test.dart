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

    Future<void> out(int no, String action, test) async {
      print('[STEP No.$no] $action');
      await tester.pumpAndSettle();
      await test();
      await Future.delayed(Duration(seconds: 1));
      await tester.pumpAndSettle();
    }

    await out(2, '"로그인" 버튼 클릭', () async {
      await tester.tap(find.byKey(ValueKey('login')));
    });

    await out(3, '이메일, 비밀번호 입력 후 로그인 버튼 클릭', () async {
      await tester.enterText(find.byKey(ValueKey('email')), 'test@stride.kr');
      await tester.enterText(find.byKey(ValueKey('password')), 'wrong1234');
      await tester.tap(find.byKey(ValueKey('login')));
    });

    await out(4, '이메일, 비밀번호 입력 후 로그인 버튼 클릭', () async {
      await tester.enterText(find.byKey(ValueKey('email')), 'test@stride.kr');
      await tester.enterText(find.byKey(ValueKey('password')), 'Test1234!');
      await tester.tap(find.byKey(ValueKey('login')));
    });

    await out(5, '상품 등록 플로팅 버튼 클릭', () async {
      await tester.tap(find.byKey(ValueKey('register')));
    });

    await out(6, '아무것도 입력하지 않고 등록 버튼 클릭', () async {
      await tester.tap(find.byKey(ValueKey('register-button')));
    });

    await out(7, '상품명, 가격, 재고 입력 후 등록 버튼 클릭', () async {
      await tester.enterText(find.byKey(ValueKey('name')), '트랙 슬리퍼');
      await tester.enterText(find.byKey(ValueKey('price')), '0');
      await tester.enterText(find.byKey(ValueKey('stock')), '10');
      await tester.tap(find.byKey(ValueKey('register-button')));
    });

    await out(8, '가격을 고쳐 입력한 후 등록 버튼 클릭', () async {
      await tester.enterText(find.byKey(ValueKey('price')), '45000');
      await tester.tap(find.byKey(ValueKey('register-button')));
    });

    await out(9, '목록 내용 확인', () async {
      await tester.dragUntilVisible(find.text('트랙 슬리퍼'), find.byKey(ValueKey('list-scroll')), Offset(0, -50));
      expect(find.text('트랙 슬리퍼'), findsOneWidget);
    });

    await out(10, '"트랙 슬리퍼" 아이템 클릭', () async {
      await tester.tap(find.text('트랙 슬리퍼'));
    });

    await out(11, '가격을 고쳐 입력한 후 수정 버튼 클릭', () async {
      await tester.enterText(find.byKey(ValueKey('edit-price')), '52000');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('edit')));
    });

    await out(12, '"트랙 슬리퍼" 아이템 클릭 후 삭제 버튼 클릭', () async {
      await tester.dragUntilVisible(find.text('트랙 슬리퍼'), find.byKey(ValueKey('list-scroll')), Offset(0, -50));
      await tester.pumpAndSettle();
      await tester.tap(find.text('트랙 슬리퍼'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('remove')));
    });

    await out(13, '다이얼로그의 취소 버튼 클릭', () async {
      await tester.tap(find.byKey(ValueKey('취소')));
    });

    await out(14, '삭제 버튼 클릭 후 다이얼로그의 삭제 버튼 클릭', () async {
      await tester.tap(find.byKey(ValueKey('remove')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('삭제')));
    });

    await out(15, '목록 내용 확인', () async {
      expect(find.text('트랙 슬리퍼'), findsNothing);
    });
  },);
}