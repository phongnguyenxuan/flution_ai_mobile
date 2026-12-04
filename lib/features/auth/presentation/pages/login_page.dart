import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/features/auth/presentation/bloc/login_cubit.dart';
import 'package:flution_ai/features/auth/presentation/widgets/google_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn đăng nhập bằng Google hoặc email, theo `LoginForm` của web app
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const double _maxFormWidth = 420;
  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<LoginCubit>().submit(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Please enter your email';
    if (!_emailPattern.hasMatch(email)) return 'Please enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) =>
      (value ?? '').isEmpty ? 'Please enter your password' : null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColorsExtension>()!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageHorizontal,
              vertical: AppSpacing.pageVertical,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxFormWidth),
              child: BlocConsumer<LoginCubit, LoginState>(
                listener: (context, state) {
                  if (state.status == LoginStatus.success &&
                      state.method == LoginMethod.email) {
                    // Cho trình quản lý mật khẩu lưu thông tin
                    TextInput.finishAutofillContext();
                  }
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Log in',
                        style: theme.textTheme.displaySmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        'Enter your email below to log in to your account',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.textSubtle,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.s8),
                      if (state.failure case final failure?) ...[
                        _ErrorBanner(
                          message: failure.nonTranslatedFailureMessage,
                        ),
                        const SizedBox(height: AppSpacing.s6),
                      ],
                      if (state.status == LoginStatus.success) ...[
                        const _SuccessBanner(),
                        const SizedBox(height: AppSpacing.s6),
                      ],
                      Card(child: _buildForm(theme, colors, state)),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(
    ThemeData theme,
    AppColorsExtension colors,
    LoginState state,
  ) {
    final enabled = !state.isSubmitting;
    bool isLoading(LoginMethod method) =>
        state.isSubmitting && state.method == method;
    const largeButton = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(
        Size.fromHeight(AppSizes.buttonHeightLarge),
      ),
    );
    const spinner = SizedBox.square(
      dimension: AppSizes.icon,
      child: CircularProgressIndicator(strokeWidth: 2),
    );

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton.icon(
                key: const Key('login_google'),
                style: largeButton,
                onPressed:
                    enabled
                        ? () {
                          FocusScope.of(context).unfocus();
                          context.read<LoginCubit>().submitGoogle();
                        }
                        : null,
                icon:
                    isLoading(LoginMethod.google)
                        ? spinner
                        : const GoogleIcon(),
                label: const Text('Continue with Google'),
              ),
              const SizedBox(height: AppSpacing.s4),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s2,
                    ),
                    child: Text(
                      'or',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.textSubtle,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: AppSpacing.s4),
              Text('Email', style: theme.textTheme.labelLarge),
              const SizedBox(height: AppSpacing.s2),
              TextFormField(
                key: const Key('login_email'),
                controller: _emailController,
                enabled: enabled,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                autocorrect: false,
                decoration: const InputDecoration(hintText: 'm@example.com'),
                validator: _validateEmail,
              ),
              const SizedBox(height: AppSpacing.s4),
              Text('Password', style: theme.textTheme.labelLarge),
              const SizedBox(height: AppSpacing.s2),
              TextFormField(
                key: const Key('login_password'),
                controller: _passwordController,
                enabled: enabled,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                autocorrect: false,
                enableSuggestions: false,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    tooltip:
                        _obscurePassword ? 'Show password' : 'Hide password',
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed:
                        () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                  ),
                ),
                validator: _validatePassword,
                onFieldSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: AppSpacing.s6),
              FilledButton(
                key: const Key('login_submit'),
                style: largeButton,
                onPressed: enabled ? _submit : null,
                child:
                    isLoading(LoginMethod.email)
                        ? spinner
                        : const Text('Continue with email'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;

  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    // `bg-destructive/10 border-destructive text-destructive` của web
    final error = Theme.of(context).colorScheme.error;
    return _Banner(
      message: message,
      textColor: error,
      fill: error.withValues(alpha: 0.1),
      border: error,
    );
  }
}

class _SuccessBanner extends StatelessWidget {
  const _SuccessBanner();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    return _Banner(
      message: 'Logged in successfully',
      textColor: colors.onSuccessContainer,
      fill: colors.successContainer,
      border: colors.success,
    );
  }
}

class _Banner extends StatelessWidget {
  final String message;
  final Color textColor;
  final Color fill;
  final Color border;

  const _Banner({
    required this.message,
    required this.textColor,
    required this.fill,
    required this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s4),
        decoration: BoxDecoration(
          color: fill,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Text(
          message,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: textColor),
        ),
      ),
    );
  }
}
