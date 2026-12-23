import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The create-account screen.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _signUp() {
    AppScope.of(context).signIn(name: _name.text, email: _email.text);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => buildRoute(Routes.home),
      ),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      background: AppColors.authBackground,
      headerColor: AppColors.authBackground,
      statusBarIcons: Brightness.dark,
      header: AppPlainTopBar(
        title: 'إنشاء حساب',
        onBack: () => goBack(context, Routes.login),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        child: Column(
          children: <Widget>[
            const SizedBox(height: 12),
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: AppColors.avatarBackground,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: AppIcon(
                  AppIconName.user,
                  height: 42,
                  color: AppColors.avatarFace,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'أضف صورتك الشخصية',
              textAlign: TextAlign.center,
              style: cairo(
                size: 12.5,
                weight: FontWeight.w400,
                height: 20 / 12.5,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 8),
            AppTextField(
              controller: _name,
              hint: 'الاسم الكامل',
              icon: AppIconName.user,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: _email,
              hint: 'البريد الإلكتروني',
              icon: AppIconName.mail,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: _password,
              hint: 'كلمة المرور',
              icon: AppIconName.lock,
              obscure: true,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: _confirm,
              hint: 'تأكيد كلمة المرور',
              icon: AppIconName.lock,
              obscure: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _signUp(),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'تسجيل حساب',
              onTap: _signUp,
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[Color(0xFF7B4FD0), Color(0xFF5B2FB0)],
              ),
              height: 56,
              radius: 16,
              fontSize: 18,
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              children: <Widget>[
                Text(
                  'لديك حساب بالفعل؟ ',
                  style: cairo(
                    size: 13,
                    weight: FontWeight.w400,
                    color: AppColors.muted,
                  ),
                ),
                GestureDetector(
                  onTap: () => goBack(context, Routes.login),
                  child: Text(
                    'تسجيل الدخول',
                    style: cairo(
                      size: 13,
                      weight: FontWeight.w800,
                      color: AppColors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
