import 'package:flutter/material.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';
import 'register_screen.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;
  bool _isAgent = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _goToApp({required String phone, String? name, bool? isAgent}) {
    final ctrl = WalletScope.of(context);
    ctrl.loginAs(
      phone: phone,
      name: name,
      isAgent: isAgent ?? _isAgent,
    );
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    _goToApp(phone: _phoneController.text.trim());
  }

  void _quickOfflineLogin() {
    final typed = _phoneController.text.trim();
    final phone = RegExp(r'^\d{7,12}$').hasMatch(typed) ? typed : '770000000';
    _goToApp(phone: phone, name: 'ضيف صافي التجريبي');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SoftPatternBackground(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: SafiLogo(size: 50, showWordmark: true),
                          ),
                          const SizedBox(width: 8),
                          const DemoPill(),
                        ],
                      ),
                      const SizedBox(height: 28),

                      // ترحيب
                      const Text(
                        'أهلاً بك في محفظتك الرقمية',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.textDark,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'تجربة كاملة بدون إنترنت — أي رقم وكلمة مرور تعمل، وجميع الأرصدة والعملاء وهميون وقابلة للتعديل.',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: AppTheme.textMuted,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // تبديل الوضع
                      _buildModeSwitch(),
                      const SizedBox(height: 16),

                      // نموذج الدخول
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppTheme.borderLight),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF2B1D7A).withValues(alpha: 0.07),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'تسجيل الدخول',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _isAgent
                                    ? 'وضع نقطة البيع / الوكيل — واجهة تجريبية'
                                    : 'وضع العميل — واجهة تجريبية',
                                style: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                textDirection: TextDirection.ltr,
                                decoration: const InputDecoration(
                                  labelText: 'رقم الهاتف (أي رقم وهمي)',
                                  hintText: 'مثال: 777123456',
                                  prefixIcon: Icon(Icons.phone_android_rounded),
                                ),
                                validator: (value) {
                                  final v = (value ?? '').trim();
                                  if (v.isEmpty) return 'أدخل أي رقم هاتف وهمي';
                                  if (!RegExp(r'^\d{7,12}$').hasMatch(v)) {
                                    return 'أدخل من 7 إلى 12 رقماً (أرقام فقط)';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: _obscure,
                                decoration: InputDecoration(
                                  labelText: 'كلمة المرور (أي كلمة)',
                                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                                  suffixIcon: IconButton(
                                    tooltip: 'إظهار / إخفاء كلمة المرور',
                                    icon: Icon(
                                      _obscure
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                    ),
                                    onPressed: () => setState(() => _obscure = !_obscure),
                                  ),
                                ),
                                validator: (value) {
                                  if ((value ?? '').isEmpty) return 'أدخل أي كلمة مرور تجريبية';
                                  return null;
                                },
                              ),
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: TextButton(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'في النسخة التجريبية: أي كلمة مرور مقبولة ولا توجد شبكة أو خادم.',
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text('نسيت كلمة المرور؟'),
                                ),
                              ),
                              const SizedBox(height: 2),
                              SizedBox(
                                height: 52,
                                child: ElevatedButton.icon(
                                  onPressed: _submit,
                                  icon: const Icon(Icons.login_rounded),
                                  label: const Text('تسجيل الدخول'),
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 48,
                                child: OutlinedButton.icon(
                                  onPressed: _quickOfflineLogin,
                                  icon: const Icon(Icons.wifi_off_rounded, size: 19),
                                  label: const Text('دخول تجريبي فوري بدون إنترنت'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'لا تمتلك حساباً؟',
                            style: TextStyle(color: AppTheme.textMuted, fontSize: 13.5),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => RegisterScreen(isAgent: _isAgent),
                                ),
                              );
                            },
                            child: const Text(
                              'إنشاء حساب تجريبي',
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // تنبيه الخصوصية
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7).withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFFF59E0B).withValues(alpha: 0.35),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.info_outline_rounded, size: 19, color: Color(0xFFB45309)),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'تطبيق تعليمي مستقل: لا يتصل بأي بنك أو محفظة حقيقية، ولا يرسل أي بيانات. جميع الأسماء والأرصدة والمعاملات وهمية.',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  height: 1.5,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModeSwitch() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: _modeButton(
              label: 'عميل',
              icon: Icons.person_rounded,
              active: !_isAgent,
              onTap: () => setState(() => _isAgent = false),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _modeButton(
              label: 'نقطة بيع / وكيل',
              icon: Icons.storefront_rounded,
              active: _isAgent,
              onTap: () => setState(() => _isAgent = true),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeButton({
    required String label,
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF5A45E0) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: active ? Colors.white : AppTheme.textMuted),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: active ? Colors.white : AppTheme.textMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
