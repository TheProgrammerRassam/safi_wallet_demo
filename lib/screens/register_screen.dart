import 'package:flutter/material.dart';
import '../models/mock_models.dart';
import '../state/wallet_state.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  final bool isAgent;
  const RegisterScreen({super.key, this.isAgent = false});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController(text: '1234');
  late bool _isAgent = widget.isAgent;
  bool _otpSent = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    setState(() => _otpSent = true);
  }

  void _finish() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final otp = _otpController.text.trim();
    if (otp.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل أي 4 أرقام كرمز تحقق تجريبي')),
      );
      return;
    }

    final ctrl = WalletScope.of(context);
    ctrl.loginAs(
      phone: _phoneController.text.trim(),
      name: _nameController.text.trim(),
      isAgent: _isAgent,
    );
    // منح رصيد ترحيبي تجريبي عند التسجيل
    ctrl.addFunds(CurrencyType.yer, 25000);

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('إنشاء حساب تجريبي'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: SafiLogo(size: 62)),
                    const SizedBox(height: 16),
                    Text(
                      _otpSent ? 'رمز التحقق التجريبي' : 'بياناتك التجريبية',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _otpSent
                          ? 'تم إرسال رمز وهمي إلى ${_phoneController.text} — أدخل أي 4 أرقام للمتابعة.'
                          : 'لن يتم إرسال أي بيانات لأي جهة. كل ما تكتبه يبقى على هذا الجهاز فقط.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.6,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 20),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: _otpSent ? _buildOtpStep() : _buildFormStep(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormStep() {
    return Container(
      key: const ValueKey('form'),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'الاسم الكامل (وهمي)',
                hintText: 'مثال: علي عبد الله',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: (value) {
                if ((value ?? '').trim().length < 2) return 'أدخل اسماً تجريبياً (حرفان على الأقل)';
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              decoration: const InputDecoration(
                labelText: 'رقم الهاتف (أي رقم وهمي)',
                hintText: '77XXXXXXX',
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
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppTheme.backgroundLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _modeButton(
                      label: 'حساب عميل',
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
            ),
            const SizedBox(height: 16),
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_rounded, size: 17, color: AppTheme.successGreen),
                SizedBox(width: 7),
                Expanded(
                  child: Text(
                    'أوافق على استخدام هذه النسخة التعليمية التجريبية فقط، ولا علاقة لها بأي جهة مالية حقيقية.',
                    style: TextStyle(fontSize: 11.5, height: 1.5, color: AppTheme.textMuted),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _sendOtp,
                icon: const Icon(Icons.sms_outlined),
                label: const Text('إرسال رمز التحقق الوهمي'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpStep() {
    return Container(
      key: const ValueKey('otp'),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFA7F3D0)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.wifi_off_rounded, size: 20, color: Color(0xFF047857)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'لا توجد رسالة SMS حقيقية. الرمز التجريبي: أي 4 أرقام (مثال 1234).',
                      style: TextStyle(fontSize: 11.5, height: 1.5, color: Colors.green.shade900),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 4,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: 12,
              ),
              decoration: const InputDecoration(
                labelText: 'رمز التحقق (4 أرقام)',
                counterText: '',
                prefixIcon: Icon(Icons.password_rounded),
              ),
              validator: (value) {
                if ((value ?? '').trim().length < 4) return 'أدخل 4 أرقام تجريبية';
                return null;
              },
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _finish,
                icon: const Icon(Icons.check_circle_outline_rounded),
                label: const Text('تأكيد وإنشاء الحساب'),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => setState(() => _otpSent = false),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('تعديل البيانات'),
            ),
          ],
        ),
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
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF5A45E0) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 17, color: active ? Colors.white : AppTheme.textMuted),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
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
