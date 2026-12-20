import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/receipt_sheet.dart';

class QrScreen extends StatefulWidget {
  const QrScreen({super.key});

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _amountToPayController = TextEditingController(text: '12500');
  final _merchantCodeController = TextEditingController(text: 'POS-88901');
  String _selectedMerchantName = 'سوبرماركت البركة';

  final List<Map<String, String>> _mockMerchants = [
    {'name': 'سوبرماركت البركة', 'code': 'POS-88901', 'category': 'مواد غذائية'},
    {'name': 'صيدلية الشفاء المركزية', 'code': 'POS-55412', 'category': 'أدوية ومستلزمات'},
    {'name': 'مطعم ومقهى النخيل', 'code': 'POS-33209', 'category': 'أطعمة ومشروبات'},
    {'name': 'إلكترونيات المستقبل', 'code': 'POS-77145', 'category': 'أجهزة وإلكترونيات'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _amountToPayController.dispose();
    _merchantCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('دفع واستلام QR'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryIndigo,
          unselectedLabelColor: AppTheme.textMuted,
          indicatorColor: AppTheme.primaryIndigo,
          tabs: const [
            Tab(icon: Icon(Icons.qr_code_2_rounded), text: 'كود الاستلام الخاص بي'),
            Tab(icon: Icon(Icons.qr_code_scanner_rounded), text: 'دفع مشتريات عبر QR'),
          ],
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: TabBarView(
          controller: _tabController,
          children: [
            // 1. كود الاستلام
            _buildMyQrTab(ctrl),

            // 2. محاكي دفع المشتريات
            _buildPayQrTab(ctrl),
          ],
        ),
      ),
    );
  }

  Widget _buildMyQrTab(WalletController ctrl) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppTheme.primaryIndigo,
                    child: Text(
                      ctrl.user.name.isNotEmpty ? ctrl.user.name[0] : 'U',
                      style: const TextStyle(fontSize: 26, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ctrl.user.name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryDeep),
                  ),
                  Text(
                    'رقم الهاتف: ${ctrl.user.phone}',
                    style: const TextStyle(fontSize: 14, color: AppTheme.textMuted),
                  ),
                  const SizedBox(height: 20),

                  // تمثيل كود QR أنيق
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.borderLight, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: _buildVisualQrPattern(),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'معرّف المحفظة: ${ctrl.user.walletId}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primaryDeep),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'أظهر هذا الكود لأي شخص ليقوم بمسحه وتحويل الأموال إلى محفظتك مباشرة.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildPayQrTab(WalletController ctrl) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'اختر متجر تجريبي للمسح السريع:',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.primaryDeep),
        ),
        const SizedBox(height: 10),

        // قائمة المتاجر التجريبية
        ...List.generate(_mockMerchants.length, (idx) {
          final m = _mockMerchants[idx];
          final isSelected = _selectedMerchantName == m['name'];

          return Card(
            color: isSelected ? AppTheme.primaryIndigo.withValues(alpha: 0.06) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isSelected ? AppTheme.primaryIndigo : AppTheme.borderLight,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppTheme.primaryIndigo.withValues(alpha: 0.12),
                child: const Icon(Icons.storefront_rounded, color: AppTheme.primaryIndigo),
              ),
              title: Text(m['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text('كود النقطة: ${m['code']} • ${m['category']}'),
              trailing: isSelected
                  ? const Icon(Icons.check_circle, color: AppTheme.primaryIndigo)
                  : const Icon(Icons.chevron_left_rounded),
              onTap: () {
                setState(() {
                  _selectedMerchantName = m['name']!;
                  _merchantCodeController.text = m['code']!;
                });
              },
            ),
          );
        }),
        const SizedBox(height: 18),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تفاصيل فاتورة الشراء: $_selectedMerchantName',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryDeep),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _merchantCodeController,
                  decoration: const InputDecoration(
                    labelText: 'رمز نقطة البيع (POS ID)',
                    prefixIcon: Icon(Icons.pin_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _amountToPayController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'مبلغ المشتريات (ر.ي)',
                    prefixIcon: Icon(Icons.shopping_bag_outlined),
                    suffixText: 'ر.ي',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {
              final amount = double.tryParse(_amountToPayController.text) ?? 0.0;
              if (amount <= 0) return;

              final success = ctrl.payQrMerchant(
                merchantName: _selectedMerchantName,
                merchantCode: _merchantCodeController.text.trim(),
                amount: amount,
                currency: CurrencyType.yer,
              );

              if (success) {
                final latestTxn = ctrl.transactions.first;
                ReceiptSheet.show(context, latestTxn);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('الرصيد المتاح غير كافٍ للدفع')),
                );
              }
            },
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: Text('تأكيد دفع ${_amountToPayController.text} ر.ي للمتجر'),
          ),
        ),
      ],
    );
  }

  /// رسم كود QR تجريبي مخصص بدون مكتبات خارجية
  Widget _buildVisualQrPattern() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildQrEye(),
            _buildQrDots(4),
            _buildQrEye(),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildQrDots(6),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.primaryIndigo,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.wallet, size: 22, color: Colors.white),
            ),
            _buildQrDots(6),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildQrEye(),
            _buildQrDots(5),
            _buildQrDots(3),
          ],
        ),
      ],
    );
  }

  Widget _buildQrEye() {
    return Container(
      width: 44,
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black87, width: 3.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Container(
          width: 18,
          height: 18,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildQrDots(int count) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        count,
        (i) => Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            color: (i % 2 == 0) ? Colors.black87 : Colors.transparent,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),
    );
  }
}
