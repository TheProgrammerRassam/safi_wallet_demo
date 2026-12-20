import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safi_wallet_demo/main.dart';
import 'package:safi_wallet_demo/models/mock_models.dart';
import 'package:safi_wallet_demo/state/wallet_state.dart';

void main() {
  group('WalletController — بيانات وهمية محلية', () {
    test('الرصيد الافتراضي والعمليات موجودة', () {
      final ctrl = WalletController();
      expect(ctrl.balances[CurrencyType.yer], 875450.0);
      expect(ctrl.transactions.length, 5);
      expect(ctrl.balances[CurrencyType.usd], 1250.0);
    });

    test('تسجيل الدخول بأي رقم وهمي يعمل محلياً', () {
      final ctrl = WalletController();
      ctrl.loginAs(phone: '770111222', name: 'مستخدم تجريبي', isAgent: true);
      expect(ctrl.user.phone, '770111222');
      expect(ctrl.user.name, 'مستخدم تجريبي');
      expect(ctrl.user.isAgent, isTrue);
      expect(ctrl.user.walletId, contains('770111222'));
    });

    test('التحويل يخصم الرصيد ويضيف عملية', () {
      final ctrl = WalletController();
      final before = ctrl.balances[CurrencyType.yer]!;
      final countBefore = ctrl.transactions.length;

      final ok = ctrl.transferFunds(
        recipientName: 'أحمد تجريبي',
        recipientPhone: '771234567',
        amount: 25000,
        currency: CurrencyType.yer,
        notes: 'اختبار',
      );

      expect(ok, isTrue);
      expect(ctrl.balances[CurrencyType.yer], before - 25000);
      expect(ctrl.transactions.length, countBefore + 1);
      expect(ctrl.transactions.first.isIncoming, isFalse);
    });

    test('التحويل يفشل عند نقص الرصيد', () {
      final ctrl = WalletController();
      final before = ctrl.balances[CurrencyType.usd]!;
      final ok = ctrl.transferFunds(
        recipientName: 'أحمد',
        recipientPhone: '771234567',
        amount: before + 1,
        currency: CurrencyType.usd,
      );
      expect(ok, isFalse);
      expect(ctrl.balances[CurrencyType.usd], before);
    });

    test('الإيداع الوهمي ودفع الفاتورة والذهب', () {
      final ctrl = WalletController();
      final before = ctrl.balances[CurrencyType.yer]!;

      ctrl.addFunds(CurrencyType.yer, 50000);
      expect(ctrl.balances[CurrencyType.yer], before + 50000);

      final paid = ctrl.payBillOrTopup(
        serviceTitle: 'كهرباء',
        serviceNumber: '9081234',
        amount: 10000,
        currency: CurrencyType.yer,
        isTopup: false,
      );
      expect(paid, isTrue);
      expect(ctrl.balances[CurrencyType.yer], before + 40000);

      final gramsBefore = ctrl.goldGrams;
      final bought = ctrl.tradeGold(isBuy: true, grams: 1, yerPerGram: 28500);
      expect(bought, isTrue);
      expect(ctrl.goldGrams, gramsBefore + 1);
    });

    test('إعادة التعيين تسترجع القيم الافتراضية', () {
      final ctrl = WalletController();
      ctrl.addFunds(CurrencyType.yer, 1000);
      ctrl.loginAs(phone: '770000000');
      ctrl.resetToDefaults();
      expect(ctrl.balances[CurrencyType.yer], 875450.0);
      expect(ctrl.user.phone, '777123456');
      expect(ctrl.transactions.length, 5);
    });
  });

  testWidgets('تسجيل دخول تجريبي بأي رقم وكلمة مرور يعرض الرئيسية', (tester) async {
    await tester.pumpWidget(const SafiWalletDemoApp());
    await tester.pumpAndSettle();

    expect(find.text('تسجيل الدخول'), findsWidgets);
    expect(find.textContaining('تجريبي'), findsWidgets);

    await tester.enterText(find.byType(TextFormField).at(0), '770555666');
    await tester.enterText(find.byType(TextFormField).at(1), '1234');
    final submit = find.widgetWithText(ElevatedButton, 'تسجيل الدخول');
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.textContaining('مساء الخير'), findsOneWidget);
    expect(find.text('الرصيد المتاح'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
  });
}
