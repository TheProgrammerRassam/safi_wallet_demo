import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/receipt_sheet.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  final _serviceNumberController = TextEditingController(text: '777123456');
  final _amountController = TextEditingController(text: '5000');

  String _selectedService = 'يمن موبايل - باقات ورصيد';
  bool _isTopup = true;

  final List<Map<String, dynamic>> _services = [
    {
      'title': 'يمن موبايل - باقات ورصيد',
      'icon': Icons.phone_android_rounded,
      'color': Color(0xFFB91C1C),
      'isTopup': true,
      'defaultNumber': '777123456',
    },
    {
      'title': 'سبأفون - شحن وباقات',
      'icon': Icons.cell_tower_rounded,
      'color': Color(0xFFD97706),
      'isTopup': true,
      'defaultNumber': '711223344',
    },
    {
      'title': 'يو (YOU) - باقات سمارت',
      'icon': Icons.signal_cellular_alt_rounded,
      'color': Color(0xFF0F766E),
      'isTopup': true,
      'defaultNumber': '733556677',
    },
    {
      'title': 'يمن نت ADSL والإنترنت المنزلي',
      'icon': Icons.wifi_rounded,
      'color': Color(0xFF2563EB),
      'isTopup': false,
      'defaultNumber': '01445566',
    },
    {
      'title': 'سداد فواتير الكهرباء',
      'icon': Icons.electric_bolt_rounded,
      'color': Color(0xFFEAB308),
      'isTopup': false,
      'defaultNumber': '9081234',
    },
    {
      'title': 'سداد فواتير المياه',
      'icon': Icons.water_drop_rounded,
      'color': Color(0xFF06B6D4),
      'isTopup': false,
      'defaultNumber': '302456',
    },
  ];

  @override
  void dispose() {
    _serviceNumberController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);
    final yerBalance = ctrl.balances[CurrencyType.yer] ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('شحن رصيد وسداد فواتير'),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // بطاقة الرصيد
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.primaryIndigo.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.primaryIndigo.withValues(alpha: 0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('الرصيد المتاح للسداد:', style: TextStyle(fontSize: 13, color: AppTheme.primaryDeep)),
                  Text(
                    '${FormatUtils.formatAmount(yerBalance)} ر.ي',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryIndigo),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            const Text(
              'اختر نوع الخدمة:',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.textDark),
            ),
            const SizedBox(height: 10),

            // قائمة الخدمات في شبكة Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.1,
              ),
              itemCount: _services.length,
              itemBuilder: (context, idx) {
                final s = _services[idx];
                final isSelected = _selectedService == s['title'];

                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedService = s['title'];
                      _isTopup = s['isTopup'];
                      _serviceNumberController.text = s['defaultNumber'];
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primaryIndigo.withValues(alpha: 0.1) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? AppTheme.primaryIndigo : AppTheme.borderLight,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: (s['color'] as Color).withValues(alpha: 0.15),
                          child: Icon(s['icon'] as IconData, color: s['color'] as Color, size: 20),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            s['title'],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              color: isSelected ? AppTheme.primaryIndigo : AppTheme.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // حقول إدخال الخدمة
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'بيانات: $_selectedService',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryDeep),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _serviceNumberController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: _isTopup ? 'رقم الهاتف المراد شحنه' : 'رقم الحساب / الفاتورة',
                        prefixIcon: const Icon(Icons.dialpad_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'المبلغ المطلوب سداده (ر.ي)',
                        prefixIcon: Icon(Icons.money_rounded),
                        suffixText: 'ر.ي',
                      ),
                    ),
                    const SizedBox(height: 10),

                    // مبالغ شحن سريعة
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildQuickAmountChip('1,000 ر.ي', 1000),
                        _buildQuickAmountChip('2,500 ر.ي', 2500),
                        _buildQuickAmountChip('5,000 ر.ي', 5000),
                        _buildQuickAmountChip('10,000 ر.ي', 10000),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),

            // زر السداد
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => _executePayment(context, ctrl),
                icon: const Icon(Icons.check_circle_outline),
                label: Text('سداد ${_amountController.text} ر.ي الآن'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAmountChip(String label, double val) {
    return ActionChip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      onPressed: () {
        setState(() => _amountController.text = val.toStringAsFixed(0));
      },
    );
  }

  void _executePayment(BuildContext context, WalletController ctrl) {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    final number = _serviceNumberController.text.trim();

    if (amount <= 0 || number.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى تحديد المبلغ ورقم الخدمة بشكل صحيح')),
      );
      return;
    }

    final success = ctrl.payBillOrTopup(
      serviceTitle: _selectedService,
      serviceNumber: number,
      amount: amount,
      currency: CurrencyType.yer,
      isTopup: _isTopup,
    );

    if (success) {
      final latestTxn = ctrl.transactions.first;
      ReceiptSheet.show(context, latestTxn);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرصيد المتاح غير كافٍ لتنفيذ هذه العملية')),
      );
    }
  }
}
