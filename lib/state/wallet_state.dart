import 'dart:math';
import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../theme/app_theme.dart';

class WalletController extends ChangeNotifier {
  // المستخدم
  late WalletUser user;

  // الأرصدة
  late Map<CurrencyType, double> balances;

  // العملة المختارة حالياً
  CurrencyType selectedCurrency = CurrencyType.yer;

  // إخفاء الرصيد
  bool hideBalance = false;

  // رصيد الذهب بالجرام
  double goldGrams = 12.5;

  // قائمة المعاملات
  late List<TransactionItem> transactions;

  // البطاقات الرقمية
  late List<DigitalCard> cards;

  // الحصالات
  late List<MoneyBoxItem> moneyBoxes;

  // المستفيدون المحفوظون
  final List<MockBeneficiary> beneficiaries = [
    const MockBeneficiary(name: 'أحمد صالح المهدي', phone: '771234567', bankOrWallet: 'محفظة أخرى'),
    const MockBeneficiary(name: 'مؤسسة النور للتجارة', phone: '733445566', bankOrWallet: 'بنك الكريمي'),
    const MockBeneficiary(name: 'سوبرماركت التوفير', phone: '711998877', bankOrWallet: 'نقطة بيع'),
    const MockBeneficiary(name: 'فاطمة خالد', phone: '778901234', bankOrWallet: 'محفظة كاش'),
  ];

  WalletController() {
    resetToDefaults();
  }

  /// إعادة تعيين كافة البيانات إلى الحالة الافتراضية
  void resetToDefaults() {
    user = WalletUser(
      name: 'علي عبد الله الحكيمي',
      phone: '777123456',
      accountNumber: '984021455',
      walletId: 'SAFI-777123456',
      isAgent: false,
    );

    balances = {
      CurrencyType.yer: 875450.0,
      CurrencyType.sar: 3450.0,
      CurrencyType.usd: 1250.0,
    };

    goldGrams = 18.75;
    hideBalance = false;
    selectedCurrency = CurrencyType.yer;

    final now = DateTime.now();
    transactions = [
      TransactionItem(
        id: 'TXN-901',
        title: 'استلام تحويل مالي',
        subtitle: 'من: محمد عادل الشرجبي',
        amount: 75000.0,
        currency: CurrencyType.yer,
        timestamp: now.subtract(const Duration(hours: 2)),
        type: TransactionType.transferIn,
        referenceId: 'REF-20261218001',
        counterparty: 'محمد عادل الشرجبي',
        counterpartyPhone: '770987654',
        notes: 'دفعة حساب متجر',
        isIncoming: true,
      ),
      TransactionItem(
        id: 'TXN-902',
        title: 'سداد فاتورة إنترنت ADSL',
        subtitle: 'يمن نت - رقم الخدمة 01456789',
        amount: 14000.0,
        currency: CurrencyType.yer,
        timestamp: now.subtract(const Duration(hours: 5)),
        type: TransactionType.billPayment,
        referenceId: 'REF-20261218002',
        counterparty: 'المؤسسة العامة للاتصالات',
        counterpartyPhone: '01456789',
        notes: 'باقة سوبر نت 50GB',
        isIncoming: false,
      ),
      TransactionItem(
        id: 'TXN-903',
        title: 'شحن رصيد يمن موبايل',
        subtitle: 'باقة مزايا الشهرية - 777123456',
        amount: 5500.0,
        currency: CurrencyType.yer,
        timestamp: now.subtract(const Duration(days: 1)),
        type: TransactionType.topup,
        referenceId: 'REF-20261217001',
        counterparty: 'يمن موبايل',
        counterpartyPhone: '777123456',
        notes: 'شحن باقة إنترنت واتصال',
        isIncoming: false,
      ),
      TransactionItem(
        id: 'TXN-904',
        title: 'دفع مشتريات QR',
        subtitle: 'سوبرماركت البركة - كاشير 3',
        amount: 32600.0,
        currency: CurrencyType.yer,
        timestamp: now.subtract(const Duration(days: 2)),
        type: TransactionType.qrPurchase,
        referenceId: 'REF-20261216005',
        counterparty: 'سوبرماركت البركة',
        counterpartyPhone: '733221100',
        notes: 'مشتريات مواد غذائية',
        isIncoming: false,
      ),
      TransactionItem(
        id: 'TXN-905',
        title: 'تحويل مالي صادر',
        subtitle: 'إلى: أحمد صالح المهدي',
        amount: 500.0,
        currency: CurrencyType.sar,
        timestamp: now.subtract(const Duration(days: 3)),
        type: TransactionType.transferOut,
        referenceId: 'REF-20261215003',
        counterparty: 'أحمد صالح المهدي',
        counterpartyPhone: '771234567',
        notes: 'حوالة مصاريف عائلية',
        isIncoming: false,
      ),
    ];

    cards = [
      DigitalCard(
        id: 'CARD-1',
        title: 'بطاقة التسوق الإلكتروني (Platinum)',
        cardNumber: '4532  8901  2345  7890',
        expiry: '11/29',
        cvv: '874',
        balance: 650.0,
        currency: CurrencyType.usd,
        primaryColor: const Color(0xFF0F766E),
        secondaryColor: const Color(0xFF134E4A),
      ),
      DigitalCard(
        id: 'CARD-2',
        title: 'بطاقة السفر الرقمية (Gold)',
        cardNumber: '5243  9012  7834  1122',
        expiry: '04/28',
        cvv: '319',
        balance: 1200.0,
        currency: CurrencyType.sar,
        primaryColor: const Color(0xFF7C2D12),
        secondaryColor: const Color(0xFF9A3412),
      ),
    ];

    moneyBoxes = [
      MoneyBoxItem(
        id: 'BOX-1',
        name: 'صندوق توفير الطوارئ',
        targetAmount: 500000.0,
        currentAmount: 280000.0,
        currency: CurrencyType.yer,
      ),
      MoneyBoxItem(
        id: 'BOX-2',
        name: 'شراء لابتوب جديد',
        targetAmount: 800.0,
        currentAmount: 450.0,
        currency: CurrencyType.usd,
      ),
    ];

    notifyListeners();
  }

  // --- دوال التحكم وتعديل البيانات الوهمية ---

  /// تسجيل دخول تجريبي بأي رقم هاتف — دون أي اتصال بالشبكة.
  /// لا يتم تخزين كلمة المرور أو التحقق منها إطلاقاً.
  void loginAs({
    required String phone,
    String? name,
    bool isAgent = false,
  }) {
    final normalized = phone.trim();
    final displayName = (name == null || name.trim().isEmpty)
        ? 'مستخدم صافي التجريبي'
        : name.trim();

    user = user.copyWith(
      name: displayName,
      phone: normalized,
      accountNumber: '9840${normalized.padLeft(6, '0').substring(0, 6)}',
      walletId: 'SAFI-${normalized.isEmpty ? '000000000' : normalized}',
      isAgent: isAgent,
    );
    notifyListeners();
  }

  /// تعديل بيانات الملف الشخصي
  void updateProfile({
    String? name,
    String? phone,
    String? accountNumber,
    bool? isAgent,
  }) {
    user = user.copyWith(
      name: name,
      phone: phone,
      accountNumber: accountNumber,
      isAgent: isAgent,
    );
    notifyListeners();
  }

  /// تعيين رصيد عملة معينة مباشرة
  void setBalance(CurrencyType currency, double newAmount) {
    balances[currency] = max(0.0, newAmount);
    notifyListeners();
  }

  /// تعيين رصيد الذهب بالجرام
  void setGoldGrams(double grams) {
    goldGrams = max(0.0, grams);
    notifyListeners();
  }

  /// إيداع في حصالة مع تحويل العملة تلقائياً من رصيد الريال
  bool depositToMoneyBoxAny(String boxId, double amount) {
    final idx = moneyBoxes.indexWhere((b) => b.id == boxId);
    if (idx == -1 || amount <= 0) return false;
    final box = moneyBoxes[idx];

    if (box.currency == CurrencyType.yer) {
      return depositToMoneyBox(boxId, amount);
    }

    final rate = box.currency == CurrencyType.usd ? 530.0 : 140.0;
    final costYer = amount * rate;
    final yer = balances[CurrencyType.yer] ?? 0.0;
    if (yer < costYer) return false;

    balances[CurrencyType.yer] = yer - costYer;
    box.currentAmount += amount;
    notifyListeners();
    return true;
  }

  /// إضافة رصيد سريع لعملة معينة (إيداع وهمي بنقرة واحدة)
  void addFunds(CurrencyType currency, double amount) {
    balances[currency] = (balances[currency] ?? 0.0) + amount;
    
    // تسجيل العملية كإيداع في السجل
    final txn = TransactionItem(
      id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 10000}',
      title: 'إيداع نقدي تجريبي مباشر',
      subtitle: 'تغذية رصيد المحفظة (Mock Deposit)',
      amount: amount,
      currency: currency,
      timestamp: DateTime.now(),
      type: TransactionType.transferIn,
      referenceId: 'DEP-${Random().nextInt(900000) + 100000}',
      counterparty: 'كاشير الإيداع التجريبي',
      counterpartyPhone: user.phone,
      notes: 'إيداع تجريبي سريع عبر لوحة التحكم',
      isIncoming: true,
    );
    transactions.insert(0, txn);
    notifyListeners();
  }

  /// إخفاء / إظهار الرصيد
  void toggleHideBalance() {
    hideBalance = !hideBalance;
    notifyListeners();
  }

  /// اختيار العملة المعروضة في الشاشة الرئيسية
  void selectCurrency(CurrencyType currency) {
    selectedCurrency = currency;
    notifyListeners();
  }

  /// التبديل بين وضع العميل ووضع الوكيل
  void toggleAgentMode() {
    user.isAgent = !user.isAgent;
    notifyListeners();
  }

  /// تنفيذ عملية تحويل مالي وهمية
  bool transferFunds({
    required String recipientName,
    required String recipientPhone,
    required double amount,
    required CurrencyType currency,
    String notes = '',
  }) {
    final current = balances[currency] ?? 0.0;
    if (amount <= 0 || current < amount) {
      return false; // رصيد غير كافٍ
    }

    // خصم الرصيد
    balances[currency] = current - amount;

    // إضافة العملية للسجل
    final txn = TransactionItem(
      id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 100000}',
      title: 'تحويل مالي إلى $recipientName',
      subtitle: 'رقم الهاتف: $recipientPhone',
      amount: amount,
      currency: currency,
      timestamp: DateTime.now(),
      type: TransactionType.transferOut,
      referenceId: 'TRF-${Random().nextInt(90000000) + 10000000}',
      counterparty: recipientName,
      counterpartyPhone: recipientPhone,
      notes: notes.isEmpty ? 'تحويل فوري عبر المحفظة' : notes,
      isIncoming: false,
    );

    transactions.insert(0, txn);
    notifyListeners();
    return true;
  }

  /// تنفيذ عملية دفع فاتورة / شحن رصيد
  bool payBillOrTopup({
    required String serviceTitle,
    required String serviceNumber,
    required double amount,
    required CurrencyType currency,
    required bool isTopup,
  }) {
    final current = balances[currency] ?? 0.0;
    if (amount <= 0 || current < amount) {
      return false;
    }

    balances[currency] = current - amount;

    final txn = TransactionItem(
      id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 100000}',
      title: serviceTitle,
      subtitle: 'رقم الخدمة: $serviceNumber',
      amount: amount,
      currency: currency,
      timestamp: DateTime.now(),
      type: isTopup ? TransactionType.topup : TransactionType.billPayment,
      referenceId: 'BILL-${Random().nextInt(9000000) + 1000000}',
      counterparty: serviceTitle,
      counterpartyPhone: serviceNumber,
      notes: 'سداد إلكتروني مباشر',
      isIncoming: false,
    );

    transactions.insert(0, txn);
    notifyListeners();
    return true;
  }

  /// تنفيذ دفع QR
  bool payQrMerchant({
    required String merchantName,
    required String merchantCode,
    required double amount,
    required CurrencyType currency,
  }) {
    final current = balances[currency] ?? 0.0;
    if (amount <= 0 || current < amount) {
      return false;
    }

    balances[currency] = current - amount;

    final txn = TransactionItem(
      id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 100000}',
      title: 'دفع QR: $merchantName',
      subtitle: 'رمز النقطة: $merchantCode',
      amount: amount,
      currency: currency,
      timestamp: DateTime.now(),
      type: TransactionType.qrPurchase,
      referenceId: 'QRP-${Random().nextInt(9000000) + 1000000}',
      counterparty: merchantName,
      counterpartyPhone: merchantCode,
      notes: 'دفع مشتريات عبر رمز الاستجابة السريعة',
      isIncoming: false,
    );

    transactions.insert(0, txn);
    notifyListeners();
    return true;
  }

  /// إضافة بطاقة رقمية تجريبية جديدة
  void addCard({required String title, CurrencyType currency = CurrencyType.usd}) {
    final index = cards.length + 1;
    cards.add(
      DigitalCard(
        id: 'CARD-${DateTime.now().millisecondsSinceEpoch}',
        title: title.trim().isEmpty ? 'بطاقة رقمية جديدة' : title.trim(),
        cardNumber: '4532  88${index.toString().padLeft(2, '0')}  7712  ${(1200 + index).toString()}',
        expiry: '12/30',
        cvv: (300 + index).toString(),
        balance: 0,
        currency: currency,
        primaryColor: index.isEven ? const Color(0xFF1D4ED8) : const Color(0xFF0F766E),
        secondaryColor: index.isEven ? const Color(0xFF1E3A8A) : const Color(0xFF134E4A),
      ),
    );
    notifyListeners();
  }

  /// شحن بطاقة رقمية من رصيد الريال
  bool reloadCard(String cardId, double amountInCardCurrency) {
    final idx = cards.indexWhere((c) => c.id == cardId);
    if (idx == -1 || amountInCardCurrency <= 0) return false;

    final card = cards[idx];
    // سعر تحويل تجريبي ثابت لتسهيل التجربة
    final rate = card.currency == CurrencyType.usd
        ? 530.0
        : card.currency == CurrencyType.sar
            ? 140.0
            : 1.0;
    final costInYer = amountInCardCurrency * rate;
    final yerBalance = balances[CurrencyType.yer] ?? 0.0;
    if (yerBalance < costInYer) return false;

    balances[CurrencyType.yer] = yerBalance - costInYer;
    card.balance += amountInCardCurrency;

    transactions.insert(
      0,
      TransactionItem(
        id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 100000}',
        title: 'شحن بطاقة: ${card.title}',
        subtitle: 'إضافة ${FormatUtils.formatAmount(amountInCardCurrency)} ${card.currency.symbol}',
        amount: costInYer,
        currency: CurrencyType.yer,
        timestamp: DateTime.now(),
        type: TransactionType.billPayment,
        referenceId: 'CRD-${Random().nextInt(9000000) + 1000000}',
        counterparty: 'إدارة البطاقات الرقمية',
        counterpartyPhone: user.phone,
        notes: 'شحن بطاقة رقمية من رصيد المحفظة',
        isIncoming: false,
      ),
    );
    notifyListeners();
    return true;
  }

  /// إضافة حصالة جديدة
  void addMoneyBox({
    required String name,
    required double target,
    required CurrencyType currency,
  }) {
    moneyBoxes.add(
      MoneyBoxItem(
        id: 'BOX-${DateTime.now().millisecondsSinceEpoch}',
        name: name.trim().isEmpty ? 'حصالة جديدة' : name.trim(),
        targetAmount: target <= 0 ? 100000 : target,
        currentAmount: 0,
        currency: currency,
      ),
    );
    notifyListeners();
  }

  /// تجميد / إلغاء تجميد بطاقة
  void toggleCardFreeze(String cardId) {
    final idx = cards.indexWhere((c) => c.id == cardId);
    if (idx != -1) {
      cards[idx].isFrozen = !cards[idx].isFrozen;
      notifyListeners();
    }
  }

  /// إيداع مبلغ في الحصالة
  bool depositToMoneyBox(String boxId, double amount) {
    final current = balances[CurrencyType.yer] ?? 0.0;
    if (amount <= 0 || current < amount) return false;

    final idx = moneyBoxes.indexWhere((b) => b.id == boxId);
    if (idx != -1) {
      balances[CurrencyType.yer] = current - amount;
      moneyBoxes[idx].currentAmount += amount;
      notifyListeners();
      return true;
    }
    return false;
  }

  /// شراء أو بيع ذهب
  bool tradeGold({required bool isBuy, required double grams, required double yerPerGram}) {
    final totalCost = grams * yerPerGram;
    final currentYer = balances[CurrencyType.yer] ?? 0.0;

    if (isBuy) {
      if (currentYer < totalCost) return false;
      balances[CurrencyType.yer] = currentYer - totalCost;
      goldGrams += grams;
    } else {
      if (goldGrams < grams) return false;
      goldGrams -= grams;
      balances[CurrencyType.yer] = currentYer + totalCost;
    }

    final txn = TransactionItem(
      id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 100000}',
      title: isBuy ? 'شراء سبائك ذهب ($grams جرام)' : 'بيع ذهب ($grams جرام)',
      subtitle: 'سعر الجرام: ${yerPerGram.toStringAsFixed(0)} ر.ي',
      amount: totalCost,
      currency: CurrencyType.yer,
      timestamp: DateTime.now(),
      type: TransactionType.gold,
      referenceId: 'GLD-${Random().nextInt(9000000) + 1000000}',
      counterparty: 'سوق الذهب بالمحفظة',
      counterpartyPhone: '777000000',
      notes: isBuy ? 'إضافة إلى رصيد الذهب بالمحفظة' : 'صرف قيمة الذهب إلى رصيد الريال',
      isIncoming: !isBuy,
    );

    transactions.insert(0, txn);
    notifyListeners();
    return true;
  }

  /// إضافة معاملة مخصصة يدوياً من لوحة التحكم
  void addCustomTransaction(TransactionItem txn) {
    transactions.insert(0, txn);
    notifyListeners();
  }

  /// تفريغ سجل العمليات بالكامل
  void clearTransactions() {
    transactions.clear();
    notifyListeners();
  }

  /// حذف معاملة
  void deleteTransaction(String id) {
    transactions.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}

/// موفر الحالة لشجرة عناصر Flutter
class WalletScope extends InheritedNotifier<WalletController> {
  const WalletScope({
    super.key,
    required WalletController controller,
    required super.child,
  }) : super(notifier: controller);

  static WalletController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<WalletScope>();
    assert(scope != null, 'لم يتم العثور على WalletScope في شجرة العناصر');
    return scope!.notifier!;
  }
}
