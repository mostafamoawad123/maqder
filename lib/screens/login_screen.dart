import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../widgets/app_image.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_text_field.dart';
import '../widgets/check_box.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The sign-in screen.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _remember = true;
  bool _prefilled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_prefilled) {
      _prefilled = true;
      _email.text = AppScope.of(context).progress.email;
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _signIn() {
    final AppState state = AppScope.of(context);
    state.signIn(email: _email.text);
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
        title: 'تسجيل الدخول',
        onBack: () => goBack(context, Routes.launch),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 6, 0, 10),
              child: Column(
                children: <Widget>[
                  SizedBox(
                    width: (0.52 * MediaQuery.sizeOf(context).width)
                        .clamp(0, 185)
                        .toDouble(),
                    child: const AppImage(AppAssets.brandFigures),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'معاً نقدر',
                    style: cairo(
                      size: 26,
                      weight: FontWeight.w900,
                      color: AppColors.navy,
                      letterSpacing: -0.4,
                    ),
                  ),
                  Text(
                    'معاً.. لحياة أفضل',
                    style: cairo(
                      size: 15,
                      weight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                ],
              ),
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
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _signIn(),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _remember = !_remember),
              child: Row(
                children: <Widget>[
                  CheckBox(on: _remember),
                  const SizedBox(width: 9),
                  Text(
                    'تذكرني',
                    style: cairo(size: 14, weight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'دخول',
              onTap: _signIn,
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
            GestureDetector(
              onTap: () => openRoute(context, Routes.support),
              child: Text(
                'نسيت كلمة المرور؟',
                style: cairo(
                  size: 13,
                  weight: FontWeight.w700,
                  color: AppColors.purple,
                ).copyWith(decoration: TextDecoration.underline),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              children: <Widget>[
                Text(
                  'ليس لديك حساب؟ ',
                  style: cairo(
                    size: 13,
                    weight: FontWeight.w400,
                    color: AppColors.muted,
                  ),
                ),
                GestureDetector(
                  onTap: () => openRoute(context, Routes.signup),
                  child: Text(
                    'إنشاء حساب',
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
