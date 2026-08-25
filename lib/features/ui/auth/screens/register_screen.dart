import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/providers/auth_provider.dart';
import 'package:evently2/core/utils/app_assets.dart';
import 'package:evently2/core/utils/app_routes.dart';
import 'package:evently2/core/utils/app_validators.dart';
import 'package:evently2/core/utils/error_text.dart';
import 'package:evently2/core/utils/firebase_utils.dart';
import 'package:evently2/core/widgets/auth_divider.dart';
import 'package:evently2/core/widgets/custom_button.dart';
import 'package:evently2/core/widgets/custom_text_form_field.dart';
import 'package:evently2/core/widgets/google_auth_button.dart';
import 'package:evently2/core/widgets/custom_back_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _nameController;
  late final TextEditingController _confirmPasswordController;
  final _formKey = GlobalKey<FormState>();

  bool _isPasswordObscured = true;
  bool _isConfirmObscured = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _nameController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final success = await auth.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (!success) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            authErrorText(l10n, auth.errorCode ?? AuthErrorCode.unknown),
          ),
        ),
      );
      return;
    }
    navigator.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Image.asset(
          isDark
              ? Assets.imagesEventlyTitleDark
              : Assets.imagesEventlyTitleLight,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 30,
              children: [
                SizedBox(height: 48),
                Text(
                  l10n.createAccount,
                  style: theme.textTheme.labelMedium,
                  textAlign: TextAlign.start,
                ),
                CustomTextFormField(
                  controller: _nameController,
                  prefixIcon: Icons.person_outline_outlined,
                  labelText: l10n.enterYourName,
                  validator: (text) => AppValidators.name(text, l10n),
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
                  suffixIcon: _isPasswordObscured
                      ? Icons.visibility_off
                      : Icons.visibility,
                  onSuffexIconPressed: () => setState(
                    () => _isPasswordObscured = !_isPasswordObscured,
                  ),
                  prefixIcon: Icons.lock_outline,
                  labelText: l10n.enterYourPassword,
                  obscureText: _isPasswordObscured,
                  maxLines: 1,
                  validator: (text) => AppValidators.password(text, l10n),
                ),
                CustomTextFormField(
                  controller: _confirmPasswordController,
                  suffixIcon: _isConfirmObscured
                      ? Icons.visibility_off
                      : Icons.visibility,
                  onSuffexIconPressed: () =>
                      setState(() => _isConfirmObscured = !_isConfirmObscured),
                  prefixIcon: Icons.lock_outline,
                  labelText: l10n.confirmYourPassword,
                  obscureText: _isConfirmObscured,
                  maxLines: 1,

                  validator: (text) => AppValidators.confirmPassword(
                    text,
                    _passwordController.text,
                    l10n,
                  ),
                ),
                CustomButton(
                  onPressed: isLoading ? null : _register,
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
                          l10n.signUp,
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
                          text: l10n.alreadyHaveAnAccount,
                          style: theme.textTheme.bodyLarge!.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        TextSpan(
                          text: l10n.login,
                          style: theme.textTheme.bodyLarge!.copyWith(
                            color: theme.colorScheme.primary,
                            decoration: TextDecoration.underline,
                            decorationColor: theme.colorScheme.primary,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              } else {
                                Navigator.of(
                                  context,
                                ).pushReplacementNamed(AppRoutes.login);
                              }
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                const AuthDivider(),
                GoogleAuthButton(label: l10n.signUp, onPressed: () {}),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
