import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';

class MoneyBoxScreen extends StatelessWidget {
  const MoneyBoxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final yerBalance = ctrl.balances[CurrencyType.yer] ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('حصالات الادخار'),
        actions: [
          IconButton(
            tooltip: 'إضافة حصالة',
            icon: const Icon(Icons.add_circle_outline_rounded),
            onPressed: () => _showAddBoxDialog(context, ctrl),
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF065F46), Color(0xFF10B981)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.savings_rounded, color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'ادخر نحو أهدافك خطوة بخطوة',
                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'الحصالات هنا أهداف وهمية للتجربة فقط',
                          style: TextStyle(color: Colors.white70, fontSize: 10.5),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'رصيد الريال المتاح: ${FormatUtils.formatAmount(yerBalance)} ر.ي',
                          style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            if (ctrl.moneyBoxes.isEmpty)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(
                  child: Text('لا توجد حصالات بعد. أضف حصالة تجريبية جديدة.'),
                ),
              ),
            ...ctrl.moneyBoxes.map(
              (box) => _MoneyBoxCard(
                box: box,
                onDeposit: () => _showDepositDialog(context, ctrl, box),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => _showAddBoxDialog(context, ctrl),
              icon: const Icon(Icons.add_rounded),
              label: const Text('إنشاء حصالة هدف جديدة'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDepositDialog(BuildContext context, WalletController ctrl, MoneyBoxItem box) {
    final amountCtrl = TextEditingController(text: '5000');
    final remaining = (box.targetAmount - box.currentAmount).clamp(0.0, double.infinity);

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('إضافة إلى: ${box.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'المتبقي للهدف: ${FormatUtils.formatAmount(remaining)} ${box.currency.symbol}\nسيتم الخصم من رصيد الريال اليمني (1 ${box.currency.symbol} = سعر تحويل تجريبي).',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.5),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'المبلغ',
                  suffixText: 'ر.ي',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981)),
              onPressed: () {
                final amount = double.tryParse(amountCtrl.text) ?? 0;
                final ok = ctrl.depositToMoneyBoxAny(box.id, amount);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ok ? 'تمت إضافة المبلغ إلى الحصالة بنجاح 🎯' : 'تعذّر الإيداع — تحقق من المبلغ أو الرصيد المتاح',
                    ),
                  ),
                );
              },
              child: const Text('إيداع'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddBoxDialog(BuildContext context, WalletController ctrl) {
    final nameCtrl = TextEditingController(text: 'صندوق السفر');
    final targetCtrl = TextEditingController(text: '300000');
    CurrencyType currency = CurrencyType.yer;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('حصالة هدف جديدة'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'اسم الهدف'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: targetCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'المبلغ المستهدف'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<CurrencyType>(
                  initialValue: currency,
                  decoration: const InputDecoration(labelText: 'العملة'),
                  items: CurrencyType.values
                      .map((c) => DropdownMenuItem(value: c, child: Text('${c.label} (${c.symbol})')))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => currency = v);
                  },
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981)),
                onPressed: () {
                  ctrl.addMoneyBox(
                    name: nameCtrl.text,
                    target: double.tryParse(targetCtrl.text) ?? 100000,
                    currency: currency,
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('إنشاء'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoneyBoxCard extends StatelessWidget {
  final MoneyBoxItem box;
  final VoidCallback onDeposit;

  const _MoneyBoxCard({required this.box, required this.onDeposit});

  @override
  Widget build(BuildContext context) {
    final progress = (box.currentAmount / box.targetAmount).clamp(0.0, 1.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.savings_rounded, color: Color(0xFF059669), size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      box.name,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textDark),
                    ),
                    Text(
                      'الهدف: ${FormatUtils.formatAmount(box.targetAmount)} ${box.currency.symbol}',
                      style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF059669)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF10B981)),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المُدخر: ${FormatUtils.formatAmount(box.currentAmount)} ${box.currency.symbol}',
                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppTheme.textDark),
              ),
              TextButton.icon(
                onPressed: onDeposit,
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF059669),
                  visualDensity: VisualDensity.compact,
                ),
                icon: const Icon(Icons.add_rounded, size: 17),
                label: const Text('إضافة مبلغ', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
