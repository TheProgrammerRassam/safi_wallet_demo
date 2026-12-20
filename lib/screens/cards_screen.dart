import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final canPop = Navigator.of(context).canPop();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            Row(
              children: [
                if (canPop) ...[
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    tooltip: 'رجوع',
                  ),
                ],
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'البطاقات الرقمية',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Text(
                        'بطاقات وهمية للشراء الإلكتروني',
                        style: TextStyle(fontSize: 11.5, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF5A45E0),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    minimumSize: Size.zero,
                  ),
                  onPressed: () => _showAddCardDialog(context, ctrl),
                  icon: const Icon(Icons.add_rounded, size: 17),
                  label: const Text('بطاقة جديدة', style: TextStyle(fontSize: 11.5)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...ctrl.cards.map(
              (card) => Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: _DigitalCardWidget(
                  card: card,
                  onFreeze: () {
                    ctrl.toggleCardFreeze(card.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          card.isFrozen
                              ? 'تم تجميد البطاقة مؤقتاً 🧊'
                              : 'تم تفعيل البطاقة من جديد ✅',
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  onReload: () => _showReloadDialog(context, ctrl, card),
                  onDetails: () => _showCardDetails(context, card),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7).withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.35)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline_rounded, size: 19, color: Color(0xFFB45309)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'أرقام البطاقات وبيانات CVV وهمية بالكامل ولا تصلح لأي استخدام حقيقي، ولا يتم حفظ أي بيانات حقيقية.',
                      style: TextStyle(fontSize: 11.5, height: 1.5, color: Color(0xFF92400E)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddCardDialog(BuildContext context, WalletController ctrl) {
    final titleCtrl = TextEditingController(text: 'بطاقة المشتريات اليومية');
    CurrencyType currency = CurrencyType.usd;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('إضافة بطاقة رقمية وهمية'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'اسم البطاقة'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<CurrencyType>(
                  initialValue: currency,
                  decoration: const InputDecoration(labelText: 'عملة البطاقة'),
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
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A45E0)),
                onPressed: () {
                  ctrl.addCard(title: titleCtrl.text, currency: currency);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تمت إضافة البطاقة الرقمية الوهمية بنجاح 💳')),
                  );
                },
                child: const Text('إضافة'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showReloadDialog(BuildContext context, WalletController ctrl, DigitalCard card) {
    final amountCtrl = TextEditingController(text: card.currency == CurrencyType.usd ? '50' : '100');

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('شحن: ${card.title}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'سيتم خصم القيمة من رصيد الريال اليمني بسعر تحويل تجريبي ثابت.',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.5),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'المبلغ المضاف للبطاقة',
                  suffixText: card.currency.symbol,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A45E0)),
              onPressed: () {
                final amount = double.tryParse(amountCtrl.text) ?? 0;
                final ok = ctrl.reloadCard(card.id, amount);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ok
                          ? 'تم شحن البطاقة بمبلغ ${FormatUtils.formatAmount(amount)} ${card.currency.symbol} ✅'
                          : 'تعذّر الشحن — تحقق من المبلغ أو من رصيد الريال اليمني',
                    ),
                  ),
                );
              },
              child: const Text('شحن البطاقة'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCardDetails(BuildContext context, DigitalCard card) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(card.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
              const SizedBox(height: 14),
              _detailRow('رقم البطاقة', card.cardNumber),
              _detailRow('تاريخ الانتهاء', card.expiry),
              _detailRow('رمز CVV', card.cvv),
              _detailRow('العملة', card.currency.label),
              _detailRow('الرصيد الحالي', '${FormatUtils.formatAmount(card.balance)} ${card.currency.symbol}'),
              _detailRow('الحالة', card.isFrozen ? 'مجمّدة مؤقتاً' : 'نشطة'),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12.5, color: AppTheme.textMuted)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppTheme.textDark),
            ),
          ),
        ],
      ),
    );
  }
}

class _DigitalCardWidget extends StatefulWidget {
  final DigitalCard card;
  final VoidCallback onFreeze;
  final VoidCallback onReload;
  final VoidCallback onDetails;

  const _DigitalCardWidget({
    required this.card,
    required this.onFreeze,
    required this.onReload,
    required this.onDetails,
  });

  @override
  State<_DigitalCardWidget> createState() => _DigitalCardWidgetState();
}

class _DigitalCardWidgetState extends State<_DigitalCardWidget> {
  bool _showCvv = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.card;
    return Column(
      children: [
        Container(
      height: 205,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [c.primaryColor, c.secondaryColor],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: c.secondaryColor.withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: -40,
            top: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),
          ),
          Positioned(
            right: -30,
            bottom: -50,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        c.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (c.isFrozen)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.ac_unit_rounded, color: Colors.white, size: 12),
                            SizedBox(width: 4),
                            Text('مجمّدة', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    const Icon(Icons.sim_card_rounded, color: Color(0xFFFDE68A), size: 30),
                    const SizedBox(width: 8),
                    Text(
                      c.id.replaceAll('CARD-', 'CARD • '),
                      style: const TextStyle(color: Colors.white54, fontSize: 10.5, letterSpacing: 0.6),
                    ),
                    const Spacer(),
                    Text(
                      c.currency.code,
                      style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  c.cardNumber,
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('EXPIRES', style: TextStyle(color: Colors.white54, fontSize: 8)),
                        Text(c.expiry, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(width: 18),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('CVV', style: TextStyle(color: Colors.white54, fontSize: 8)),
                        GestureDetector(
                          onTap: () => setState(() => _showCvv = !_showCvv),
                          child: Text(
                            _showCvv ? c.cvv : '•••',
                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('الرصيد', style: TextStyle(color: Colors.white60, fontSize: 9.5)),
                        Text(
                          '${FormatUtils.formatAmount(c.balance)} ${c.currency.symbol}',
                          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (c.isFrozen)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
        ],
      ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _CardActionButton(
                icon: Icons.add_card_rounded,
                label: 'شحن البطاقة',
                color: const Color(0xFF5A45E0),
                onTap: widget.onReload,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _CardActionButton(
                icon: c.isFrozen ? Icons.play_circle_outline_rounded : Icons.ac_unit_rounded,
                label: c.isFrozen ? 'تفعيل' : 'تجميد',
                color: const Color(0xFF0EA5A4),
                onTap: widget.onFreeze,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _CardActionButton(
                icon: Icons.info_outline_rounded,
                label: 'التفاصيل',
                color: const Color(0xFF64748B),
                onTap: widget.onDetails,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CardActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _CardActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.borderLight),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
