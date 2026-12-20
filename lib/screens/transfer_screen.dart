import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/receipt_sheet.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _phoneController = TextEditingController(text: '771234567');
  final _nameController = TextEditingController(text: 'أحمد صالح المهدي');
  final _amountController = TextEditingController(text: '25000');
  final _noteController = TextEditingController(text: 'دفعة مشتريات');
  CurrencyType _selectedCurrency = CurrencyType.yer;

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final availableBalance = ctrl.balances[_selectedCurrency] ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تحويل مالي فوري (تجريبي)'),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // بطاقة الرصيد المتاح
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryIndigo, AppTheme.primaryDeep],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الرصيد المتاح للتحويل',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${FormatUtils.formatAmount(availableBalance)} ${_selectedCurrency.symbol}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  DropdownButton<CurrencyType>(
                    value: _selectedCurrency,
                    dropdownColor: AppTheme.primaryDeep,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    underline: const SizedBox(),
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                    items: CurrencyType.values.map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: Text('${c.label} (${c.symbol})'),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedCurrency = val);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // قائمة جهات اتصال سريعة
            const Text(
              'مستفيدون محفوظون سريعاً:',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: ctrl.beneficiaries.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final b = ctrl.beneficiaries[idx];
                  return ActionChip(
                    avatar: const CircleAvatar(
                      backgroundColor: AppTheme.primaryIndigo,
                      child: Icon(Icons.person, size: 14, color: Colors.white),
                    ),
                    label: Text(b.name, style: const TextStyle(fontSize: 12)),
                    onPressed: () {
                      setState(() {
                        _nameController.text = b.name;
                        _phoneController.text = b.phone;
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 18),

            // حقول الإدخال
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'رقم هاتف المستفيد',
                        prefixIcon: Icon(Icons.phone_iphone_rounded),
                        hintText: '77XXXXXXX',
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'اسم المستفيد بالكامل',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'المبلغ المراد تحويله',
                        prefixIcon: const Icon(Icons.attach_money_rounded),
                        suffixText: _selectedCurrency.symbol,
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _noteController,
                      decoration: const InputDecoration(
                        labelText: 'ملاحظات / الغرض من التحويل (اختياري)',
                        prefixIcon: Icon(Icons.note_alt_outlined),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // زر تأكيد التحويل
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => _confirmAndExecuteTransfer(context, ctrl),
                icon: const Icon(Icons.send_rounded),
                label: const Text('تأكيد وإرسال التحويل التجريبي'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmAndExecuteTransfer(BuildContext context, WalletController ctrl) {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();

    if (amount <= 0 || name.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى ملء جميع الحقول المطلوبة بمبلغ صحيح')),
      );
      return;
    }

    final available = ctrl.balances[_selectedCurrency] ?? 0.0;
    if (available < amount) {
      // إمكانية شحن سريع أو التنبيه
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('الرصيد غير كافٍ'),
          content: Text(
            'رصيدك المتاح هو ${FormatUtils.formatAmount(available)} ${_selectedCurrency.symbol} والمطلوب هو ${FormatUtils.formatAmount(amount)} ${_selectedCurrency.symbol}.\n\nهل ترغب في شحن رصيد تجريبي فوري مجاناً وإتمام العملية؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                ctrl.addFunds(_selectedCurrency, amount + 50000);
                _performTransfer(context, ctrl, name, phone, amount);
              },
              child: const Text('شحن تجريبي تلقائي وإتمام ✅'),
            ),
          ],
        ),
      );
      return;
    }

    // تأكيد PIN تجريبي سريع
    showDialog(
      context: context,
      builder: (ctx) {
        final pinController = TextEditingController(text: '1234');
        return AlertDialog(
          title: const Text('تأكيد رمز PIN'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('أدخل رمز PIN لتأكيد تحويل ${FormatUtils.formatAmount(amount)} ${_selectedCurrency.symbol} إلى $name ($phone)'),
              const SizedBox(height: 12),
              TextField(
                controller: pinController,
                obscureText: true,
                keyboardType: TextInputType.number,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'رمز PIN التجريبي (أي رمز)'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('تراجع')),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                _performTransfer(context, ctrl, name, phone, amount);
              },
              child: const Text('تأكيد الخصم'),
            ),
          ],
        );
      },
    );
  }

  void _performTransfer(
    BuildContext context,
    WalletController ctrl,
    String name,
    String phone,
    double amount,
  ) {
    final success = ctrl.transferFunds(
      recipientName: name,
      recipientPhone: phone,
      amount: amount,
      currency: _selectedCurrency,
      notes: _noteController.text.trim(),
    );

    if (success) {
      final latestTxn = ctrl.transactions.first;
      ReceiptSheet.show(context, latestTxn);
    }
  }
}
