import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';
import '../widgets/receipt_sheet.dart';
import '../widgets/transaction_tile.dart';
import 'bills_screen.dart';
import 'gold_screen.dart';
import 'money_box_screen.dart';
import 'qr_screen.dart';
import 'transfer_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onSelectTab;

  const HomeScreen({super.key, required this.onSelectTab});

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final balance = ctrl.balances[ctrl.selectedCurrency] ?? 0;
    final firstName = ctrl.user.name.trim().split(' ').first;
    final moneyBox = ctrl.moneyBoxes.isNotEmpty ? ctrl.moneyBoxes.first : null;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: const Color(0xFF5A45E0),
          onRefresh: () async {
            await Future<void>.delayed(const Duration(milliseconds: 500));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم تحديث البيانات الوهمية محلياً — لا يوجد اتصال بالشبكة.'),
                  duration: Duration(seconds: 2),
                ),
              );
            }
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              // الشريط العلوي
              Row(
                children: [
                  const SafiLogo(size: 42),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'مساء الخير، $firstName',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textDark,
                          ),
                        ),
                        Text(
                          ctrl.user.isAgent ? 'حساب نقطة بيع تجريبي' : 'حساب عميل تجريبي',
                          style: const TextStyle(fontSize: 11.5, color: AppTheme.textMuted),
                        ),
                      ],
                    ),
                  ),
                  const DemoPill(label: 'DEMO'),
                  const SizedBox(width: 8),
                  _IconBadge(
                    icon: Icons.notifications_none_rounded,
                    badge: '3',
                    onTap: () => _showNotifications(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // بطاقة الرصيد
              _BalanceCard(
                balance: balance,
                currency: ctrl.selectedCurrency,
                hidden: ctrl.hideBalance,
                walletId: ctrl.user.walletId,
                onToggle: ctrl.toggleHideBalance,
                onSelectCurrency: ctrl.selectCurrency,
                onTopUp: () => _showTopUpSheet(context, ctrl),
              ),
              const SizedBox(height: 16),

              // إجراءات سريعة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _QuickAction(
                    icon: Icons.send_rounded,
                    label: 'تحويل',
                    color: const Color(0xFF5A45E0),
                    onTap: () => _push(context, const TransferScreen()),
                  ),
                  _QuickAction(
                    icon: Icons.receipt_long_rounded,
                    label: 'فواتير',
                    color: const Color(0xFF0EA5A4),
                    onTap: () => _push(context, const BillsScreen()),
                  ),
                  _QuickAction(
                    icon: Icons.qr_code_scanner_rounded,
                    label: 'دفع QR',
                    color: const Color(0xFFF59E0B),
                    onTap: () => _push(context, const QrScreen()),
                  ),
                  _QuickAction(
                    icon: Icons.grid_view_rounded,
                    label: 'المزيد',
                    color: const Color(0xFF64748B),
                    onTap: () => onSelectTab(2),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // شريط ترويجي
              _PromoBanner(
                onTap: () => _push(context, const MoneyBoxScreen()),
              ),
              const SizedBox(height: 22),

              _SectionHeader(
                title: 'خدماتك',
                actionLabel: 'الكل',
                onAction: () => onSelectTab(2),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 8,
                childAspectRatio: 0.86,
                children: [
                  _ServiceTile(
                    icon: Icons.swap_horiz_rounded,
                    label: 'حوالات',
                    color: const Color(0xFF5A45E0),
                    onTap: () => _push(context, const TransferScreen()),
                  ),
                  _ServiceTile(
                    icon: Icons.credit_card_rounded,
                    label: 'بطاقات',
                    color: const Color(0xFF0F766E),
                    onTap: () => onSelectTab(3),
                  ),
                  _ServiceTile(
                    icon: Icons.savings_rounded,
                    label: 'حصالة',
                    color: const Color(0xFF10B981),
                    onTap: () => _push(context, const MoneyBoxScreen()),
                  ),
                  _ServiceTile(
                    icon: Icons.monetization_on_rounded,
                    label: 'ذهب',
                    color: const Color(0xFFD97706),
                    onTap: () => _push(context, const GoldScreen()),
                  ),
                  _ServiceTile(
                    icon: Icons.people_alt_rounded,
                    label: 'مستفيدون',
                    color: const Color(0xFF2563EB),
                    onTap: () => _showBeneficiaries(context),
                  ),
                  _ServiceTile(
                    icon: Icons.storefront_rounded,
                    label: 'نقاط بيع',
                    color: const Color(0xFFDB2777),
                    onTap: () => _push(context, const QrScreen()),
                  ),
                  _ServiceTile(
                    icon: Icons.wifi_rounded,
                    label: 'إنترنت',
                    color: const Color(0xFF0891B2),
                    onTap: () => _push(context, const BillsScreen()),
                  ),
                  _ServiceTile(
                    icon: Icons.tune_rounded,
                    label: 'المزيد',
                    color: const Color(0xFF64748B),
                    onTap: () => onSelectTab(2),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // الحصالة
              if (moneyBox != null) ...[
                _MoneyBoxPreview(
                  box: moneyBox,
                  onTap: () => _push(context, const MoneyBoxScreen()),
                ),
                const SizedBox(height: 22),
              ],

              // آخر العمليات
              _SectionHeader(
                title: 'آخر العمليات',
                actionLabel: 'عرض الكل',
                onAction: () => onSelectTab(1),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppTheme.borderLight),
                ),
                child: Column(
                  children: [
                    ...ctrl.transactions.take(4).map(
                          (t) => Column(
                            children: [
                              TransactionTile(
                                transaction: t,
                                onTap: () => ReceiptSheet.show(context, t),
                              ),
                              if (t != ctrl.transactions.take(4).last)
                                const Divider(height: 1, color: Color(0xFFF1F5F9)),
                            ],
                          ),
                        ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: Text(
                  'جميع البيانات وهمية · تعمل دون إنترنت · صافي Demo',
                  style: TextStyle(fontSize: 10.5, color: Colors.grey.shade500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _showNotifications(BuildContext context) {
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
              const SizedBox(height: 18),
              const Text(
                'الإشعارات التجريبية',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 14),
              _NotificationItem(
                icon: Icons.arrow_downward_rounded,
                color: AppTheme.successGreen,
                title: 'استلمت 75,000 ر.ي',
                subtitle: 'من محمد عادل الشرجبي · قبل ساعتين',
              ),
              _NotificationItem(
                icon: Icons.receipt_long_rounded,
                color: const Color(0xFF2563EB),
                title: 'تم سداد فاتورة الإنترنت',
                subtitle: 'يمن نت · 14,000 ر.ي · قبل 5 ساعات',
              ),
              _NotificationItem(
                icon: Icons.card_giftcard_rounded,
                color: const Color(0xFFD97706),
                title: 'عرض تجريبي: نقاط مضاعفة',
                subtitle: 'هذه رسالة وهمية ضمن النسخة التعليمية',
              ),
              const SizedBox(height: 12),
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

  void _showTopUpSheet(BuildContext context, WalletController ctrl) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'إيداع رصيد تجريبي فوري',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 4),
              const Text(
                'اختر مبلغاً لإضافته إلى رصيد الريال اليمني. سيُسجل كعملية وهمية في السجل.',
                style: TextStyle(fontSize: 12, color: AppTheme.textMuted, height: 1.5),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [5000.0, 10000.0, 25000.0, 50000.0, 100000.0, 500000.0]
                    .map(
                      (amount) => ActionChip(
                        label: Text('+${FormatUtils.formatAmount(amount)} ر.ي'),
                        onPressed: () {
                          ctrl.addFunds(CurrencyType.yer, amount);
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'تمت إضافة ${FormatUtils.formatAmount(amount)} ر.ي إلى الرصيد التجريبي.',
                              ),
                            ),
                          );
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 14),
              OutlinedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('إلغاء'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBeneficiaries(BuildContext context) {
    final ctrl = WalletScope.of(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'المستفيدون المحفوظون',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              ...ctrl.beneficiaries.map(
                (b) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFEDE9FE),
                    child: Text(
                      b.name.characters.first,
                      style: const TextStyle(
                        color: Color(0xFF5A45E0),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  title: Text(b.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${b.phone} · ${b.bankOrWallet}'),
                  trailing: const Icon(Icons.chevron_left_rounded),
                  onTap: () {
                    Navigator.pop(ctx);
                    _push(context, const TransferScreen());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final double balance;
  final CurrencyType currency;
  final bool hidden;
  final String walletId;
  final VoidCallback onToggle;
  final ValueChanged<CurrencyType> onSelectCurrency;
  final VoidCallback onTopUp;

  const _BalanceCard({
    required this.balance,
    required this.currency,
    required this.hidden,
    required this.walletId,
    required this.onToggle,
    required this.onSelectCurrency,
    required this.onTopUp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2B1D7A), Color(0xFF5A45E0), Color(0xFF7C5CFF)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3B2DB5).withValues(alpha: 0.28),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(painter: _CardPatternPainter()),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.account_balance_wallet_rounded,
                              color: Colors.white70, size: 18),
                          const SizedBox(width: 7),
                          const Text(
                            'الرصيد المتاح',
                            style: TextStyle(color: Colors.white70, fontSize: 12.5),
                          ),
                          const Spacer(),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            tooltip: hidden ? 'إظهار الرصيد' : 'إخفاء الرصيد',
                            onPressed: onToggle,
                            icon: Icon(
                              hidden ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                              color: Colors.white70,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Row(
                          key: ValueKey(hidden),
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              hidden ? '••••••' : FormatUtils.formatAmount(balance),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: Text(
                                currency.symbol,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'محفظة $walletId',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white54, fontSize: 10.5),
                            ),
                          ),
                          InkWell(
                            onTap: onTopUp,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.add_rounded, color: Colors.white, size: 15),
                                  SizedBox(width: 4),
                                  Text(
                                    'إيداع تجريبي',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: CurrencyType.values.map((c) {
            final active = c == currency;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: c == CurrencyType.usd ? 0 : 6),
                child: InkWell(
                  onTap: () => onSelectCurrency(c),
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFF5A45E0) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: active ? const Color(0xFF5A45E0) : AppTheme.borderLight,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          c.code,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: active ? Colors.white : AppTheme.textMuted,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          c.symbol,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: active ? Colors.white70 : AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _CardPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white.withValues(alpha: 0.06);
    canvas.drawCircle(Offset(size.width * 0.88, -8), size.width * 0.32, p);
    canvas.drawCircle(Offset(size.width * 0.08, size.height + 10), size.width * 0.24, p);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = const Color(0xFF2DD4BF).withValues(alpha: 0.25);
    for (int i = 0; i < 3; i++) {
      canvas.drawArc(
        Rect.fromCircle(
          center: Offset(size.width * 0.95, size.height * 0.15),
          radius: 50.0 + i * 24,
        ),
        math.pi * 0.5,
        math.pi * 1.1,
        false,
        arc,
      );
    }
    final dot = Paint()..color = Colors.white.withValues(alpha: 0.12);
    for (double x = 12; x < size.width * 0.55; x += 18) {
      for (double y = 12; y < size.height * 0.5; y += 18) {
        canvas.drawCircle(Offset(x, y), 1.1, dot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final String? badge;
  final VoidCallback onTap;

  const _IconBadge({required this.icon, required this.onTap, this.badge});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.borderLight),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, size: 21, color: AppTheme.textDark),
            if (badge != null)
              Positioned(
                top: 7,
                right: 8,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: color.withValues(alpha: 0.18)),
                ),
                child: Icon(icon, color: color, size: 25),
              ),
              const SizedBox(height: 7),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.borderLight),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: color, size: 21),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  final VoidCallback onTap;
  const _PromoBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF0F766E), Color(0xFF115E59)],
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.savings_rounded, color: Color(0xFF5EEAD4), size: 26),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ادخر بذكاء مع حصالة صافي',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'حدّد هدفك، وأضف مبالغ وهمية خطوة بخطوة',
                    style: TextStyle(color: Colors.white70, fontSize: 10.5),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_back_rounded, color: Colors.white70, size: 20),
          ],
        ),
      ),
    );
  }
}

class _MoneyBoxPreview extends StatelessWidget {
  final MoneyBoxItem box;
  final VoidCallback onTap;

  const _MoneyBoxPreview({required this.box, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final progress = (box.currentAmount / box.targetAmount).clamp(0.0, 1.0);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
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
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.savings_rounded, color: Color(0xFF059669), size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        box.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Text(
                        '${FormatUtils.formatAmount(box.currentAmount)} من ${FormatUtils.formatAmount(box.targetAmount)} ${box.currency.symbol}',
                        style: const TextStyle(fontSize: 10.5, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${(progress * 100).round()}%',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF059669),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                backgroundColor: const Color(0xFFF1F5F9),
                valueColor: const AlwaysStoppedAnimation(Color(0xFF10B981)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: AppTheme.textDark,
          ),
        ),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            visualDensity: VisualDensity.compact,
            foregroundColor: const Color(0xFF5A45E0),
          ),
          child: Text(actionLabel, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _NotificationItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
