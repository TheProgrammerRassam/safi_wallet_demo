import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../theme/app_theme.dart';

class ReceiptSheet extends StatelessWidget {
  final TransactionItem transaction;

  const ReceiptSheet({super.key, required this.transaction});

  static void show(BuildContext context, TransactionItem txn) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ReceiptSheet(transaction: txn),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.isIncoming;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // شريط السحب
          Container(
            width: 44,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 18),

          // أيقونة الحالة
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppTheme.successGreen.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppTheme.successGreen,
              size: 44,
            ),
          ),
          const SizedBox(height: 12),

          const Text(
            'سند إلكتروني لعملية مكتملة بنجاح',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryDeep,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'عملية تجريبية وهمية (Mock Transaction)',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 16),

          // المبلغ
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.backgroundLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderLight),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${isIncome ? '+' : '-'}${FormatUtils.formatAmount(transaction.amount)}',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: isIncome ? AppTheme.successGreen : AppTheme.errorRed,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  transaction.currency.symbol,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // تفاصيل السند
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderLight),
            ),
            child: Column(
              children: [
                _buildRow('نوع العملية', transaction.type.title),
                const Divider(height: 18),
                _buildRow('الرقم المرجعي', transaction.referenceId, isCode: true),
                const Divider(height: 18),
                _buildRow('التاريخ والوقت', FormatUtils.formatDateTime(transaction.timestamp)),
                const Divider(height: 18),
                _buildRow(
                  isIncome ? 'المحول منه' : 'المستفيد / الوجهة',
                  '${transaction.counterparty} (${transaction.counterpartyPhone})',
                ),
                if (transaction.notes.isNotEmpty) ...[
                  const Divider(height: 18),
                  _buildRow('ملاحظات', transaction.notes),
                ],
                const Divider(height: 18),
                _buildRow('حالة الإشعار', 'تم الإرسال والخصم الفوري ✅'),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // تمثيل الباركود الشكلي
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                35,
                (index) => Container(
                  width: (index % 4 == 0) ? 4 : (index % 3 == 0) ? 3 : 1.5,
                  height: 32,
                  margin: const EdgeInsets.symmetric(horizontal: 1.5),
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // أزرار المشاركة والإغلاق
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تم نسخ بيانات السند التجريبي بنجاح ✅'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  label: const Text('نسخ السند'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check, size: 18),
                  label: const Text('تم'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isCode = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppTheme.textMuted,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isCode ? AppTheme.primaryIndigo : AppTheme.textDark,
              fontFamily: isCode ? 'monospace' : null,
            ),
          ),
        ),
      ],
    );
  }
}
