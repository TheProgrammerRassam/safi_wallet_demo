import 'package:flutter/material.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';
import 'mock_control_screen.dart';

class ProfileScreen extends StatelessWidget {
  final Future<void> Function() onLogout;

  const ProfileScreen({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    final ctrl = WalletScope.of(context);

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
                  child: Text(
                    'حسابي',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                  ),
                ),
                const DemoPill(),
              ],
            ),
            const SizedBox(height: 14),

            // بطاقة الملف الشخصي
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2B1D7A), Color(0xFF5A45E0)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 2),
                        ),
                        child: Center(
                          child: Text(
                            ctrl.user.name.trim().isNotEmpty ? ctrl.user.name.trim()[0] : 'ص',
                            style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ctrl.user.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '+967 ${ctrl.user.phone}',
                              textDirection: TextDirection.ltr,
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                ctrl.user.isAgent ? 'نقطة بيع / وكيل' : 'عميل',
                                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'تعديل البيانات',
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.15),
                        ),
                        onPressed: () => _showEditProfileDialog(context, ctrl),
                        icon: const Icon(Icons.edit_rounded, color: Colors.white, size: 19),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _profileInfo('رقم الحساب', ctrl.user.accountNumber),
                        Container(width: 1, height: 26, color: Colors.white24),
                        _profileInfo('معرّف المحفظة', ctrl.user.walletId),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // إحصاءات
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'عدد العمليات',
                    value: '${ctrl.transactions.length}',
                    icon: Icons.receipt_long_rounded,
                    color: const Color(0xFF5A45E0),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatCard(
                    label: 'البطاقات',
                    value: '${ctrl.cards.length}',
                    icon: Icons.credit_card_rounded,
                    color: const Color(0xFF0F766E),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatCard(
                    label: 'الحصالات',
                    value: '${ctrl.moneyBoxes.length}',
                    icon: Icons.savings_rounded,
                    color: const Color(0xFF10B981),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            _sectionTitle('إدارة البيانات التجريبية'),
            const SizedBox(height: 8),
            _MenuTile(
              icon: Icons.tune_rounded,
              color: const Color(0xFF7C3AED),
              title: 'لوحة التحكم بالبيانات الوهمية',
              subtitle: 'تعديل الاسم، الهاتف، الأرصدة، الذهب وإضافة عمليات',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const MockControlScreen()),
                );
              },
            ),
            _MenuTile(
              icon: Icons.restart_alt_rounded,
              color: const Color(0xFFD97706),
              title: 'إعادة تعيين البيانات للوضع الافتراضي',
              subtitle: 'استعادة الرصيد والعمليات والبطاقات الأصلية',
              onTap: () => _confirmReset(context, ctrl),
            ),
            const SizedBox(height: 18),

            _sectionTitle('حول التطبيق'),
            const SizedBox(height: 8),
            _MenuTile(
              icon: Icons.science_outlined,
              color: const Color(0xFF0EA5A4),
              title: 'نسخة تعليمية تجريبية — Demo',
              subtitle: 'لا تتصل بأي خادم، ولا تستخدم أي بيانات حقيقية',
              onTap: () => _showAboutDialog(context),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 48,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.errorRed,
                  side: BorderSide(color: AppTheme.errorRed.withValues(alpha: 0.5)),
                ),
                onPressed: onLogout,
                icon: const Icon(Icons.logout_rounded, size: 19),
                label: const Text('تسجيل الخروج'),
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                'صافي — Safi Wallet Demo v1.0.0 · بدون إنترنت',
                style: TextStyle(fontSize: 10.5, color: Colors.grey.shade500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 9.5)),
        const SizedBox(height: 2),
        Text(
          value,
          textDirection: TextDirection.ltr,
          style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _sectionTitle(String s) {
    return Text(
      s,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppTheme.textDark),
    );
  }

  void _showEditProfileDialog(BuildContext context, WalletController ctrl) {
    final nameCtrl = TextEditingController(text: ctrl.user.name);
    final phoneCtrl = TextEditingController(text: ctrl.user.phone);

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تعديل بيانات الحساب الوهمي'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'الاسم'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'رقم الهاتف'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A45E0)),
              onPressed: () {
                final phone = phoneCtrl.text.trim();
                ctrl.loginAs(
                  phone: phone.isEmpty ? ctrl.user.phone : phone,
                  name: nameCtrl.text.trim().isEmpty ? ctrl.user.name : nameCtrl.text.trim(),
                  isAgent: ctrl.user.isAgent,
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تحديث بيانات الحساب الوهمي ✅')),
                );
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmReset(BuildContext context, WalletController ctrl) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          icon: const Icon(Icons.restart_alt_rounded, color: Color(0xFFD97706), size: 34),
          title: const Text('إعادة التعيين'),
          content: const Text(
            'سيتم استرجاع جميع البيانات الوهمية الافتراضية (الاسم، الرصيد، العمليات، البطاقات، الحصالات). هل تريد المتابعة؟',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, height: 1.6),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706)),
              onPressed: () {
                ctrl.resetToDefaults();
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تمت إعادة تعيين البيانات الوهمية بنجاح 🔄')),
                );
              },
              child: const Text('إعادة تعيين'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          icon: const SafiLogo(size: 52),
          title: const Text('صافي — محفظة رقمية تجريبية'),
          content: const Text(
            'نموذج تعليمي/تجريبي مستقل لتعلم بناء تطبيقات المحافظ الرقمية باستخدام Flutter.\n\n'
            '• جميع البيانات وهمية ومحلية بالكامل.\n'
            '• لا يتصل التطبيق بأي شبكة أو خادم.\n'
            '• يمكنك تعديل الاسم والهاتف والأرصدة والعمليات من لوحة التحكم.\n'
            '• لا علاقة له بأي بنك أو محفظة أو جهة مالية حقيقية.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, height: 1.7),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A45E0)),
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

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 5),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: color)),
          const SizedBox(height: 1),
          Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderLight),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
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
                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: AppTheme.textDark),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 10.5, color: AppTheme.textMuted, height: 1.35),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_left_rounded, color: AppTheme.textMuted, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
