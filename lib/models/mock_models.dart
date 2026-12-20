import 'package:flutter/material.dart';

/// نموذج المستخدم التجريبي
class WalletUser {
  String name;
  String phone;
  String accountNumber;
  String walletId;
  bool isAgent;
  String nationalId;

  WalletUser({
    required this.name,
    required this.phone,
    required this.accountNumber,
    required this.walletId,
    this.isAgent = false,
    this.nationalId = '101-0098765-4',
  });

  WalletUser copyWith({
    String? name,
    String? phone,
    String? accountNumber,
    String? walletId,
    bool? isAgent,
    String? nationalId,
  }) {
    return WalletUser(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      accountNumber: accountNumber ?? this.accountNumber,
      walletId: walletId ?? this.walletId,
      isAgent: isAgent ?? this.isAgent,
      nationalId: nationalId ?? this.nationalId,
    );
  }
}

/// العملات المدعومة في المحفظة
enum CurrencyType {
  yer('ر.ي', 'ريال يمني', 'YER'),
  sar('ر.س', 'ريال سعودي', 'SAR'),
  usd('\$', 'دولار أمريكي', 'USD');

  final String symbol;
  final String label;
  final String code;
  const CurrencyType(this.symbol, this.label, this.code);
}

/// نوع المعاملة
enum TransactionType {
  transferIn('إيداع / استلام تحويل', Icons.arrow_downward, Color(0xFF10B981)),
  transferOut('تحويل مالي صادر', Icons.arrow_upward, Color(0xFFEF4444)),
  billPayment('سداد فاتورة', Icons.receipt_long, Color(0xFF3B82F6)),
  topup('شحن رصيد وباقات', Icons.phone_android, Color(0xFF8B5CF6)),
  qrPurchase('دفع مشتريات QR', Icons.qr_code_scanner, Color(0xFFF59E0B)),
  cashOut('سحب نقدي', Icons.atm, Color(0xFFEC4899)),
  gold('شراء / بيع ذهب', Icons.monetization_on, Color(0xFFEAB308));

  final String title;
  final IconData icon;
  final Color color;
  const TransactionType(this.title, this.icon, this.color);
}

/// نموذج العملية المالية
class TransactionItem {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final CurrencyType currency;
  final DateTime timestamp;
  final TransactionType type;
  final String referenceId;
  final String counterparty;
  final String counterpartyPhone;
  final String notes;
  final bool isIncoming;

  TransactionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.currency,
    required this.timestamp,
    required this.type,
    required this.referenceId,
    required this.counterparty,
    required this.counterpartyPhone,
    this.notes = '',
    required this.isIncoming,
  });
}

/// نموذج البطاقة الرقمية
class DigitalCard {
  final String id;
  String title;
  String cardNumber;
  String expiry;
  String cvv;
  double balance;
  CurrencyType currency;
  bool isFrozen;
  Color primaryColor;
  Color secondaryColor;

  DigitalCard({
    required this.id,
    required this.title,
    required this.cardNumber,
    required this.expiry,
    required this.cvv,
    required this.balance,
    this.currency = CurrencyType.usd,
    this.isFrozen = false,
    this.primaryColor = const Color(0xFF0F766E),
    this.secondaryColor = const Color(0xFF134E4A),
  });
}

/// نموذج الحصالة
class MoneyBoxItem {
  final String id;
  String name;
  double targetAmount;
  double currentAmount;
  CurrencyType currency;
  String colorHex;

  MoneyBoxItem({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.currentAmount,
    this.currency = CurrencyType.yer,
    this.colorHex = '#10B981',
  });
}

/// جهة اتصال وهمية سريعة
class MockBeneficiary {
  final String name;
  final String phone;
  final String bankOrWallet;

  const MockBeneficiary({
    required this.name,
    required this.phone,
    required this.bankOrWallet,
  });
}
