import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/receipt_sheet.dart';
import '../widgets/transaction_tile.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final _searchController = TextEditingController();
  String _filter = 'الكل';
  CurrencyType? _currencyFilter;

  final _filters = ['الكل', 'واردة', 'صادرة', 'تحويلات', 'فواتير', 'شحن'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TransactionItem> _filtered(List<TransactionItem> all) {
    final query = _searchController.text.trim().toLowerCase();
    return all.where((t) {
      final matchesSearch = query.isEmpty ||
          t.title.toLowerCase().contains(query) ||
          t.counterparty.toLowerCase().contains(query) ||
          t.counterpartyPhone.contains(query) ||
          t.referenceId.toLowerCase().contains(query);

      final matchesCurrency = _currencyFilter == null || t.currency == _currencyFilter;

      bool matchesFilter = true;
      switch (_filter) {
        case 'واردة':
          matchesFilter = t.isIncoming;
          break;
        case 'صادرة':
          matchesFilter = !t.isIncoming;
          break;
        case 'تحويلات':
          matchesFilter = t.type == TransactionType.transferIn ||
              t.type == TransactionType.transferOut;
          break;
        case 'فواتير':
          matchesFilter = t.type == TransactionType.billPayment;
          break;
        case 'شحن':
          matchesFilter = t.type == TransactionType.topup;
          break;
        default:
          matchesFilter = true;
      }

      return matchesSearch && matchesCurrency && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final list = _filtered(ctrl.transactions);
    final incoming = list.where((t) => t.isIncoming).fold<double>(0, (s, t) => s + t.amount);
    final outgoing = list.where((t) => !t.isIncoming).fold<double>(0, (s, t) => s + t.amount);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'سجل العمليات',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textDark,
                          ),
                        ),
                        Text(
                          'كل الحركات المالية الوهمية في مكان واحد',
                          style: TextStyle(fontSize: 11.5, color: AppTheme.textMuted),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${list.length} عملية',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF5A45E0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'ابحث بالاسم أو الرقم أو المرجع...',
                  prefixIcon: const Icon(Icons.search_rounded, size: 21),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 19),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 7),
                itemBuilder: (context, i) {
                  final f = _filters[i];
                  final active = _filter == f;
                  return ChoiceChip(
                    label: Text(f, style: TextStyle(fontSize: 11.5, color: active ? Colors.white : AppTheme.textMuted)),
                    selected: active,
                    showCheckmark: false,
                    selectedColor: const Color(0xFF5A45E0),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: active ? const Color(0xFF5A45E0) : AppTheme.borderLight),
                    onSelected: (_) => setState(() => _filter = f),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // ملخص سريع
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.borderLight),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _SummaryCell(
                        label: 'إجمالي الوارد',
                        value: FormatUtils.formatAmount(incoming),
                        color: AppTheme.successGreen,
                        icon: Icons.south_west_rounded,
                      ),
                    ),
                    Container(width: 1, height: 34, color: AppTheme.borderLight),
                    Expanded(
                      child: _SummaryCell(
                        label: 'إجمالي الصادر',
                        value: FormatUtils.formatAmount(outgoing),
                        color: AppTheme.errorRed,
                        icon: Icons.north_east_rounded,
                      ),
                    ),
                    Container(width: 1, height: 34, color: AppTheme.borderLight),
                    Expanded(
                      child: _SummaryCell(
                        label: 'عدد العمليات',
                        value: '${list.length}',
                        color: const Color(0xFF5A45E0),
                        icon: Icons.receipt_long_rounded,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: list.isEmpty
                  ? _EmptyState(onClear: () {
                      _searchController.clear();
                      setState(() {
                        _filter = 'الكل';
                        _currencyFilter = null;
                      });
                    })
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                      itemCount: list.length,
                      separatorBuilder: (_, _) => Container(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        height: 1,
                        color: const Color(0xFFF1F5F9),
                      ),
                      itemBuilder: (context, i) {
                        final t = list[i];
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.borderLight),
                          ),
                          child: TransactionTile(
                            transaction: t,
                            onTap: () => ReceiptSheet.show(context, t),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCell extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _SummaryCell({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
            Text(label, style: const TextStyle(fontSize: 9.5, color: AppTheme.textMuted)),
          ],
        ),
        const SizedBox(height: 3),
        FittedBox(
          child: Text(
            value,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: color),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onClear;
  const _EmptyState({required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.search_off_rounded, size: 34, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 14),
            const Text(
              'لا توجد عمليات مطابقة',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            const Text(
              'جرّب تغيير كلمة البحث أو الفلتر.',
              style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 14),
            OutlinedButton(onPressed: onClear, child: const Text('مسح الفلاتر')),
          ],
        ),
      ),
    );
  }
}
