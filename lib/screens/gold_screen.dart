import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/receipt_sheet.dart';

class GoldScreen extends StatefulWidget {
  const GoldScreen({super.key});

  @override
  State<GoldScreen> createState() => _GoldScreenState();
}

class _GoldScreenState extends State<GoldScreen> {
  static const double _gramPrice = 28500.0;
  bool _isBuy = true;
  final _gramsController = TextEditingController(text: '1');

  @override
  void dispose() {
    _gramsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final grams = double.tryParse(_gramsController.text) ?? 0;
    final total = grams * _gramPrice;
    final yerBalance = ctrl.balances[CurrencyType.yer] ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('الذهب — شراء وبيع')),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF78350F), Color(0xFFD97706), Color(0xFFFBBF24)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.monetization_on_rounded, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text('رصيد الذهب في المحفظة', style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${ctrl.goldGrams.toStringAsFixed(2)} جرام',
                    style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'القيمة التقديرية: ${FormatUtils.formatAmount(ctrl.goldGrams * _gramPrice)} ر.ي',
                    style: const TextStyle(color: Colors.white70, fontSize: 11.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.borderLight),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('سعر الجرام التجريبي', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                  Text(
                    '${FormatUtils.formatAmount(_gramPrice)} ر.ي',
                    style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w900, color: Color(0xFFB45309)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // تبويب شراء / بيع
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.borderLight),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _tabButton('شراء ذهب', Icons.add_rounded, _isBuy, () => setState(() => _isBuy = true)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _tabButton('بيع ذهب', Icons.remove_rounded, !_isBuy, () => setState(() => _isBuy = false)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _gramsController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'الكمية بالجرام',
                      prefixIcon: Icon(Icons.scale_rounded),
                      suffixText: 'جرام',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [0.5, 1.0, 2.0, 5.0]
                        .map(
                          (g) => ActionChip(
                            label: Text('$g جم', style: const TextStyle(fontSize: 11)),
                            onPressed: () {
                              setState(() => _gramsController.text = g.toString());
                            },
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isBuy ? 'الإجمالي المطلوب' : 'العائد المتوقع',
                        style: const TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
                      ),
                      Text(
                        '${FormatUtils.formatAmount(total)} ر.ي',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: _isBuy ? const Color(0xFFB45309) : const Color(0xFF059669),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isBuy ? const Color(0xFFB45309) : const Color(0xFF059669),
                      ),
                      onPressed: () {
                        if (grams <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('أدخل كمية صحيحة أكبر من صفر')),
                          );
                          return;
                        }
                        if (_isBuy && total > yerBalance) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'رصيد الريال غير كافٍ. المتاح: ${FormatUtils.formatAmount(yerBalance)} ر.ي — يمكنك شحنه من لوحة التحكم.',
                              ),
                            ),
                          );
                          return;
                        }
                        if (!_isBuy && grams > ctrl.goldGrams) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('كمية الذهب المتاحة غير كافية للبيع')),
                          );
                          return;
                        }

                        final ok = ctrl.tradeGold(isBuy: _isBuy, grams: grams, yerPerGram: _gramPrice);
                        if (ok && ctrl.transactions.isNotEmpty) {
                          ReceiptSheet.show(context, ctrl.transactions.first);
                        }
                      },
                      icon: Icon(_isBuy ? Icons.shopping_cart_checkout_rounded : Icons.sell_rounded),
                      label: Text(_isBuy ? 'تأكيد شراء الذهب' : 'تأكيد بيع الذهب'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'ملاحظة: سعر الذهب ثابت تجريبيًا لأغراض العرض فقط، والعمليات تُسجَّل في سجل عمليات المحفظة.',
              style: TextStyle(fontSize: 11, color: AppTheme.textMuted, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(String label, IconData icon, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFB45309) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 17, color: active ? Colors.white : AppTheme.textMuted),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: active ? Colors.white : AppTheme.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
