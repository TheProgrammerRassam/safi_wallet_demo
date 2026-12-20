import 'dart:math';
import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';

class MockControlScreen extends StatefulWidget {
  const MockControlScreen({super.key});

  @override
  State<MockControlScreen> createState() => _MockControlScreenState();
}

class _MockControlScreenState extends State<MockControlScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _accountController;
  late TextEditingController _yerBalanceController;
  late TextEditingController _sarBalanceController;
  late TextEditingController _usdBalanceController;
  late TextEditingController _goldGramsController;

  // معاملات مخصصة
  final _customTxnTitleController = TextEditingController(text: 'تحويل شركة تجارية');
  final _customTxnAmountController = TextEditingController(text: '150000');
  final _customTxnPhoneController = TextEditingController(text: '777888999');
  TransactionType _customTxnType = TransactionType.transferIn;
  CurrencyType _customTxnCurrency = CurrencyType.yer;

  @override
  void initState() {
    super.initState();
    final ctrl = WalletScope.of(context);
    _nameController = TextEditingController(text: ctrl.user.name);
    _phoneController = TextEditingController(text: ctrl.user.phone);
    _accountController = TextEditingController(text: ctrl.user.accountNumber);
    _yerBalanceController = TextEditingController(
      text: (ctrl.balances[CurrencyType.yer] ?? 0.0).toStringAsFixed(0),
    );
    _sarBalanceController = TextEditingController(
      text: (ctrl.balances[CurrencyType.sar] ?? 0.0).toStringAsFixed(0),
    );
    _usdBalanceController = TextEditingController(
      text: (ctrl.balances[CurrencyType.usd] ?? 0.0).toStringAsFixed(0),
    );
    _goldGramsController = TextEditingController(
      text: ctrl.goldGrams.toStringAsFixed(2),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _accountController.dispose();
    _yerBalanceController.dispose();
    _sarBalanceController.dispose();
    _usdBalanceController.dispose();
    _goldGramsController.dispose();
    _customTxnTitleController.dispose();
    _customTxnAmountController.dispose();
    _customTxnPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة التحكم بالبيانات الوهمية ⚡'),
        actions: [
          IconButton(
            tooltip: 'إعادة التعيين للافتراضي',
            icon: const Icon(Icons.restart_alt_rounded, color: AppTheme.errorRed),
            onPressed: () {
              ctrl.resetToDefaults();
              setState(() {
                _nameController.text = ctrl.user.name;
                _phoneController.text = ctrl.user.phone;
                _accountController.text = ctrl.user.accountNumber;
                _yerBalanceController.text =
                    (ctrl.balances[CurrencyType.yer] ?? 0.0).toStringAsFixed(0);
                _sarBalanceController.text =
                    (ctrl.balances[CurrencyType.sar] ?? 0.0).toStringAsFixed(0);
                _usdBalanceController.text =
                    (ctrl.balances[CurrencyType.usd] ?? 0.0).toStringAsFixed(0);
                _goldGramsController.text = ctrl.goldGrams.toStringAsFixed(2);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تمت استعادة البيانات الافتراضية بنجاح 🔄')),
              );
            },
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // تنبيه أوفلاين
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryIndigo.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.primaryIndigo.withValues(alpha: 0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.tune_rounded, color: AppTheme.primaryIndigo, size: 24),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'هذه اللوحة تتيح لك تخصيص كل شيء في المحفظة محلياً (الاسم، رقم الهاتف، الأرصدة، نوع الحساب، إضافة عمليات مخصصة) بنقرة واحدة.',
                      style: TextStyle(fontSize: 12.5, color: AppTheme.primaryDeep),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 1. قسم بيانات المستخدم
            _buildSectionHeader('1. بيانات الحساب والملف الشخصي', Icons.person_outline),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'اسم صاحب المحفظة',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'رقم الهاتف الوهمي',
                        prefixIcon: Icon(Icons.phone_android_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _accountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رقم الحساب',
                        prefixIcon: Icon(Icons.numbers_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // التبديل بين عميل ووكيل
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('وضع نقطة بيع / وكيل (POS Mode)'),
                      subtitle: Text(
                        ctrl.user.isAgent ? 'حساب تاجر ووكيل نشط' : 'حساب عميل عادي نشط',
                        style: const TextStyle(fontSize: 12),
                      ),
                      value: ctrl.user.isAgent,
                      activeThumbColor: AppTheme.primaryIndigo,
                      onChanged: (val) {
                        ctrl.toggleAgentMode();
                      },
                    ),

                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ctrl.updateProfile(
                            name: _nameController.text.trim(),
                            phone: _phoneController.text.trim(),
                            accountNumber: _accountController.text.trim(),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم تحديث بيانات الحساب بنجاح ✅')),
                          );
                        },
                        icon: const Icon(Icons.save_rounded, size: 18),
                        label: const Text('حفظ بيانات الحساب'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 2. قسم تعديل الأرصدة
            _buildSectionHeader('2. تعديل الأرصدة مباشرة', Icons.account_balance_wallet_outlined),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _yerBalanceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رصيد الريال اليمني (YER)',
                        prefixIcon: Icon(Icons.money_rounded),
                        suffixText: 'ر.ي',
                      ),
                    ),
                    const SizedBox(height: 8),
                    // أزرار زيادة سريعة لليمني
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildQuickAddChip(ctrl, CurrencyType.yer, 50000, '+50 ألف'),
                        _buildQuickAddChip(ctrl, CurrencyType.yer, 100000, '+100 ألف'),
                        _buildQuickAddChip(ctrl, CurrencyType.yer, 500000, '+500 ألف'),
                        _buildQuickAddChip(ctrl, CurrencyType.yer, 1000000, '+مليون'),
                      ],
                    ),
                    const SizedBox(height: 14),

                    TextField(
                      controller: _sarBalanceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رصيد الريال السعودي (SAR)',
                        prefixIcon: Icon(Icons.payments_outlined),
                        suffixText: 'ر.س',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildQuickAddChip(ctrl, CurrencyType.sar, 500, '+500 ر.س'),
                        _buildQuickAddChip(ctrl, CurrencyType.sar, 1000, '+1,000 ر.س'),
                        _buildQuickAddChip(ctrl, CurrencyType.sar, 5000, '+5,000 ر.س'),
                      ],
                    ),
                    const SizedBox(height: 14),

                    TextField(
                      controller: _usdBalanceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رصيد الدولار الأمريكي (USD)',
                        prefixIcon: Icon(Icons.attach_money_rounded),
                        suffixText: '\$',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildQuickAddChip(ctrl, CurrencyType.usd, 100, '+100 \$'),
                        _buildQuickAddChip(ctrl, CurrencyType.usd, 500, '+500 \$'),
                        _buildQuickAddChip(ctrl, CurrencyType.usd, 1000, '+1,000 \$'),
                      ],
                    ),
                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final yer = double.tryParse(_yerBalanceController.text) ?? 0.0;
                          final sar = double.tryParse(_sarBalanceController.text) ?? 0.0;
                          final usd = double.tryParse(_usdBalanceController.text) ?? 0.0;
                          ctrl.setBalance(CurrencyType.yer, yer);
                          ctrl.setBalance(CurrencyType.sar, sar);
                          ctrl.setBalance(CurrencyType.usd, usd);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم تطبيق الأرصدة الجديدة بنجاح 💰')),
                          );
                        },
                        icon: const Icon(Icons.check_circle_outline, size: 18),
                        label: const Text('تطبيق الأرصدة المكتوبة'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 3. قسم رصيد الذهب والحصالة
            _buildSectionHeader('3. رصيد الذهب والحصالة', Icons.savings_outlined),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _goldGramsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رصيد الذهب (بالجرام)',
                        prefixIcon: Icon(Icons.monetization_on_outlined),
                        suffixText: 'جرام',
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          final g = double.tryParse(_goldGramsController.text) ?? 0.0;
                          ctrl.setGoldGrams(g);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم تحديث رصيد الذهب بنجاح ✨')),
                          );
                        },
                        child: const Text('حفظ رصيد الذهب'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 4. قسم إضافة معاملة مخصصة يدوياً
            _buildSectionHeader('4. إنشاء معاملة مالية مخصصة فوراً', Icons.receipt_long_outlined),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _customTxnTitleController,
                      decoration: const InputDecoration(
                        labelText: 'عنوان المعاملة / الطرف الآخر',
                        prefixIcon: Icon(Icons.title_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _customTxnAmountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'المبلغ',
                        prefixIcon: Icon(Icons.attach_money_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _customTxnPhoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'رقم الهاتف للطرف الآخر',
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // اختيار العملة
                    DropdownButtonFormField<CurrencyType>(
                      initialValue: _customTxnCurrency,
                      decoration: const InputDecoration(labelText: 'العملة'),
                      items: CurrencyType.values.map((c) {
                        return DropdownMenuItem(
                          value: c,
                          child: Text('${c.label} (${c.symbol})'),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _customTxnCurrency = val);
                      },
                    ),
                    const SizedBox(height: 12),

                    // اختيار نوع المعاملة
                    DropdownButtonFormField<TransactionType>(
                      initialValue: _customTxnType,
                      decoration: const InputDecoration(labelText: 'نوع العملية'),
                      items: TransactionType.values.map((t) {
                        return DropdownMenuItem(
                          value: t,
                          child: Row(
                            children: [
                              Icon(t.icon, color: t.color, size: 20),
                              const SizedBox(width: 8),
                              Text(t.title),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _customTxnType = val);
                      },
                    ),
                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentGold,
                        ),
                        onPressed: () {
                          final amount =
                              double.tryParse(_customTxnAmountController.text) ?? 1000.0;
                          final isIncoming = _customTxnType == TransactionType.transferIn;

                          final newTxn = TransactionItem(
                            id: 'TXN-${DateTime.now().millisecondsSinceEpoch % 100000}',
                            title: _customTxnTitleController.text.trim(),
                            subtitle:
                                '${_customTxnType.title} - ${_customTxnPhoneController.text}',
                            amount: amount,
                            currency: _customTxnCurrency,
                            timestamp: DateTime.now(),
                            type: _customTxnType,
                            referenceId: 'MAN-${Random().nextInt(9000000) + 1000000}',
                            counterparty: _customTxnTitleController.text.trim(),
                            counterpartyPhone: _customTxnPhoneController.text.trim(),
                            notes: 'تمت إضافتها يدوياً عبر لوحة التحكم بالبيانات الوهمية',
                            isIncoming: isIncoming,
                          );

                          ctrl.addCustomTransaction(newTxn);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('تمت إضافة المعاملة بنجاح إلى سجل العمليات 🧾'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.add_card_rounded, size: 18),
                        label: const Text('إضافة المعاملة إلى السجل'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // زر تفريغ السجل
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.errorRed,
                side: const BorderSide(color: AppTheme.errorRed),
              ),
              onPressed: () {
                ctrl.clearTransactions();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تفريغ سجل العمليات بالكامل 🗑️')),
                );
              },
              icon: const Icon(Icons.delete_sweep_rounded),
              label: const Text('تفريغ سجل العمليات بالكامل'),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.primaryIndigo),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryDeep,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAddChip(
    WalletController ctrl,
    CurrencyType curr,
    double amount,
    String label,
  ) {
    return ActionChip(
      label: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
      backgroundColor: AppTheme.primaryIndigo.withValues(alpha: 0.08),
      side: BorderSide(color: AppTheme.primaryIndigo.withValues(alpha: 0.3)),
      onPressed: () {
        ctrl.addFunds(curr, amount);
        setState(() {
          if (curr == CurrencyType.yer) {
            _yerBalanceController.text =
                (ctrl.balances[CurrencyType.yer] ?? 0.0).toStringAsFixed(0);
          } else if (curr == CurrencyType.sar) {
            _sarBalanceController.text =
                (ctrl.balances[CurrencyType.sar] ?? 0.0).toStringAsFixed(0);
          } else if (curr == CurrencyType.usd) {
            _usdBalanceController.text =
                (ctrl.balances[CurrencyType.usd] ?? 0.0).toStringAsFixed(0);
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تمت إضافة $label إلى رصيد ${curr.label} بنجاح ⚡'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }
}
