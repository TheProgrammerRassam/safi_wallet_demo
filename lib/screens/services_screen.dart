import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';
import 'bills_screen.dart';
import 'cards_screen.dart';
import 'gold_screen.dart';
import 'mock_control_screen.dart';
import 'money_box_screen.dart';
import 'qr_screen.dart';
import 'transfer_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الخدمات',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Text(
                        'كل خدمات المحفظة التجريبية — تعمل محلياً',
                        style: TextStyle(fontSize: 11.5, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),
                const DemoPill(),
              ],
            ),
            const SizedBox(height: 16),

            // بانر لوحة التحكم
            InkWell(
              onTap: () => _push(context, const MockControlScreen()),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2B1D7A), Color(0xFF5A45E0)],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.tune_rounded, color: Color(0xFF5EEAD4), size: 25),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'لوحة التحكم بالبيانات الوهمية',
                            style: TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w900),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'عدّل الاسم، الرقم، الرصيد، الذهب والعمليات بنفسك',
                            style: TextStyle(color: Colors.white70, fontSize: 10.5),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),

            _groupTitle('التحويلات والمدفوعات'),
            const SizedBox(height: 10),
            _servicesGrid(context, [
              _ServiceItem('تحويل مالي', 'إرسال فوري وهمي', Icons.send_rounded, const Color(0xFF5A45E0), const TransferScreen()),
              _ServiceItem('فواتير وشحن', 'كهرباء، مياه، إنترنت', Icons.receipt_long_rounded, const Color(0xFF0EA5A4), const BillsScreen()),
              _ServiceItem('دفع QR', 'امسح وادفع للمتاجر', Icons.qr_code_scanner_rounded, const Color(0xFFF59E0B), const QrScreen()),
              _ServiceItem('كود الاستلام', 'اعرض رمز محفظتك', Icons.qr_code_2_rounded, const Color(0xFF2563EB), const QrScreen()),
            ]),
            const SizedBox(height: 22),

            _groupTitle('الادخار والاستثمار'),
            const SizedBox(height: 10),
            _servicesGrid(context, [
              _ServiceItem('الحصالات', 'أهداف ادخار وهمية', Icons.savings_rounded, const Color(0xFF10B981), const MoneyBoxScreen()),
              _ServiceItem('الذهب', 'شراء وبيع بالجرام', Icons.monetization_on_rounded, const Color(0xFFD97706), const GoldScreen()),
              _ServiceItem('البطاقات الرقمية', 'بطاقات وإدارة الرصيد', Icons.credit_card_rounded, const Color(0xFF0F766E), const CardsScreen()),
              _ServiceItem('المحافظ الفرعية', 'قريباً — عرض تجريبي', Icons.account_tree_rounded, const Color(0xFF64748B), null),
            ]),
            const SizedBox(height: 22),

            _groupTitle('أدوات التجربة'),
            const SizedBox(height: 10),
            _servicesGrid(context, [
              _ServiceItem('لوحة التحكم', 'تعديل كل البيانات', Icons.tune_rounded, const Color(0xFF7C3AED), const MockControlScreen()),
              _ServiceItem('المستفيدون', 'جهات اتصال تجريبية', Icons.people_alt_rounded, const Color(0xFFDB2777), null),
              _ServiceItem('سجل العمليات', 'كل الحركات المالية', Icons.list_alt_rounded, const Color(0xFF0891B2), null),
              _ServiceItem('حول التطبيق', 'نسخة تعليمية مستقلة', Icons.info_outline_rounded, const Color(0xFF475569), null),
            ]),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7).withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.35)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.science_outlined, size: 19, color: Color(0xFFB45309)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'كل الخدمات هنا محاكاة تعليمية محلية (Mock). لا تتصل بأي مزود خدمة أو جهة مالية حقيقية.',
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

  Widget _groupTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: const Color(0xFF5A45E0),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w900,
            color: AppTheme.textDark,
          ),
        ),
      ],
    );
  }

  Widget _servicesGrid(BuildContext context, List<_ServiceItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (context, i) {
        final item = items[i];
        return InkWell(
          onTap: () {
            if (item.screen != null) {
              _push(context, item.screen!);
            } else {
              _showPlaceholder(context, item.title);
            }
          },
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.borderLight),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: item.color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(item.icon, color: item.color, size: 22),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10, color: AppTheme.textMuted, height: 1.3),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _showPlaceholder(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          icon: const Icon(Icons.science_outlined, color: Color(0xFF5A45E0), size: 34),
          title: Text(title, textAlign: TextAlign.center),
          content: const Text(
            'هذه الميزة غير مفعّلة في النموذج التجريبي الحالي. يمكنك تجربة التحويل، الفواتير، QR، البطاقات، الحصالة، الذهب، ولوحة التحكم بالبيانات الوهمية.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, height: 1.6),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('حسناً'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget? screen;

  _ServiceItem(this.title, this.subtitle, this.icon, this.color, this.screen);
}
