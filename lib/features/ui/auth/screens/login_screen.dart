import 'package:evently2/core/utils/app_assets.dart';
import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/providers/auth_provider.dart';
import 'package:evently2/core/utils/app_routes.dart';
import 'package:evently2/core/utils/app_validators.dart';
import 'package:evently2/core/utils/error_text.dart';
import 'package:evently2/core/utils/firebase_utils.dart';
import 'package:evently2/core/widgets/auth_divider.dart';
import 'package:evently2/core/widgets/custom_button.dart';
import 'package:evently2/core/widgets/custom_text_form_field.dart';
import 'package:evently2/core/widgets/google_auth_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObsecured = true;

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final success = await auth.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted || success) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          authErrorText(l10n, auth.errorCode ?? AuthErrorCode.unknown),
        ),
      ),
    );
  }

  Future<void> _sendPasswordReset() async {
    final l10n = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final email = _emailController.text.trim();
    if (AppValidators.email(email, l10n) != null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.enterEmailFirst)));
      return;
    }

    final success = await auth.sendPasswordReset(email);

    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          success
              ? l10n.resetEmailSent
              : authErrorText(l10n, auth.errorCode ?? AuthErrorCode.unknown),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 30,
                children: [
                  SizedBox(height: 48),
                  Image.asset(
                    isDark
                        ? Assets.imagesEventlyLogo
                        : Assets.imagesEventlyLogo,
                    height: 180,
                    width: 130,
                  ),
                  CustomTextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    labelText: l10n.enterYourEmail,
                    validator: (text) => AppValidators.email(text, l10n),
                  ),
                  CustomTextFormField(
                    controller: _passwordController,
                    suffixIcon: isObsecured
                        ? Icons.visibility_off
                        : Icons.visibility,
                    onSuffexIconPressed: () {
                      setState(() {
                        isObsecured = !isObsecured;
                      });
                    },
                    prefixIcon: Icons.lock_outline,
                    labelText: l10n.enterYourPassword,
                    validator: (text) => AppValidators.password(text, l10n),
                    obscureText: isObsecured,
                    maxLines: 1,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: isLoading ? null : _sendPasswordReset,
                        child: Text(
                          l10n.forgetPassword,
                          style: theme.textTheme.bodyLarge!.copyWith(
                            color: theme.colorScheme.primary,
                            decoration: TextDecoration.underline,
                            decorationColor: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  CustomButton(
                    onPressed: isLoading ? null : _login,
                    label: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            l10n.login,
                            style: theme.textTheme.labelMedium!.copyWith(
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: <TextSpan>[
                          TextSpan(
                            text: l10n.dontHaveAnAccount,
                            style: theme.textTheme.bodyLarge!.copyWith(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          TextSpan(
                            text: l10n.createAccount,
                            style: theme.textTheme.bodyLarge!.copyWith(
                              color: theme.colorScheme.primary,
                              decoration: TextDecoration.underline,
                              decorationColor: theme.colorScheme.primary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.of(
                                  context,
                                ).pushNamed(AppRoutes.register);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const AuthDivider(),
                  GoogleAuthButton(
                    label: l10n.loginWithGoogle,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
