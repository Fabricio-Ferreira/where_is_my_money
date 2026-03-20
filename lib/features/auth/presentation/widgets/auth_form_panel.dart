import 'package:finance_ai/core/constants/app_constants.dart';
import 'package:finance_ai/core/utils/password_reset_redirect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:finance_ai/core/di/injection.dart';
import 'package:finance_ai/core/theme/app_colors.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_event.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_state.dart';
import 'package:finance_ai/features/auth/domain/usecases/send_password_reset_email.dart';

class AuthFormPanel extends StatefulWidget {
  final VoidCallback onAuthSuccess;
  final VoidCallback onClose;
  final bool showBrandHeader;
  final bool showFooterLink;
  final bool showCloseButton;
  final AuthBloc? authBloc;

  const AuthFormPanel({
    super.key,
    required this.onAuthSuccess,
    required this.onClose,
    this.showBrandHeader = true,
    this.showFooterLink = true,
    this.showCloseButton = false,
    this.authBloc,
  });

  @override
  State<AuthFormPanel> createState() => _AuthFormPanelState();
}

class _AuthFormPanelState extends State<AuthFormPanel>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _registerFormKey = GlobalKey<FormState>();
  final TextEditingController _loginEmailController = TextEditingController();
  final TextEditingController _loginPasswordController =
      TextEditingController();
  final TextEditingController _registerNameController =
      TextEditingController();
  final TextEditingController _registerEmailController =
      TextEditingController();
  final TextEditingController _registerPasswordController =
      TextEditingController();
  final TextEditingController _registerConfirmPasswordController =
      TextEditingController();
  bool _isLoginPasswordVisible = false;
  bool _isRegisterPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _registerNameController.dispose();
    _registerEmailController.dispose();
    _registerPasswordController.dispose();
    _registerConfirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget consumer = BlocConsumer<AuthBloc, AuthState>(
      listener: _handleStateChange,
      builder: (BuildContext context, AuthState state) {
        final bool isLoading = state.maybeMap(
          loading: (_) => true,
          orElse: () => false,
        );
        return _buildPanel(context, isLoading);
      },
    );
    if (widget.authBloc != null) {
      return BlocProvider<AuthBloc>.value(
        value: widget.authBloc!,
        child: consumer,
      );
    }
    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: consumer,
    );
  }

  Widget _buildPanel(BuildContext context, bool isLoading) {
    final Widget card = _AuthCard(
      tabController: _tabController,
      showCloseButton: widget.showCloseButton,
      onClose: widget.onClose,
      loginForm: _buildLoginForm(context, isLoading),
      registerForm: _buildRegisterForm(context, isLoading),
      isLoading: isLoading,
      onGoogleSignIn: () => _handleGoogleSignIn(context),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.showBrandHeader) ...[
          const _BrandHeader(),
          const SizedBox(height: 24),
        ],
        card,
        if (widget.showFooterLink) ...[
          const SizedBox(height: 24),
          _buildFooterLink(),
        ],
      ],
    );
  }

  Widget _buildLoginForm(BuildContext context, bool isLoading) {
    return Form(
      key: _loginFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FieldLabel(text: 'EMAIL'),
          const SizedBox(height: 8),
          _EmailField(controller: _loginEmailController),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _FieldLabel(text: 'SENHA'),
              GestureDetector(
                onTap: isLoading
                    ? null
                    : () => _handleForgotPassword(context),
                child: Text(
                  'Esqueci minha senha',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _PasswordField(
            controller: _loginPasswordController,
            isVisible: _isLoginPasswordVisible,
            onToggle: () => setState(() {
              _isLoginPasswordVisible = !_isLoginPasswordVisible;
            }),
          ),
          const SizedBox(height: 24),
          _GradientButton(
            label: 'Entrar',
            isLoading: isLoading,
            onPressed: () => _handleSignIn(context),
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterForm(BuildContext context, bool isLoading) {
    return Form(
      key: _registerFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FieldLabel(text: 'NOME COMPLETO'),
          const SizedBox(height: 8),
          _NameField(controller: _registerNameController),
          const SizedBox(height: 20),
          const _FieldLabel(text: 'EMAIL'),
          const SizedBox(height: 8),
          _EmailField(controller: _registerEmailController),
          const SizedBox(height: 20),
          const _FieldLabel(text: 'SENHA'),
          const SizedBox(height: 8),
          _PasswordField(
            controller: _registerPasswordController,
            isVisible: _isRegisterPasswordVisible,
            onToggle: () => setState(() {
              _isRegisterPasswordVisible = !_isRegisterPasswordVisible;
            }),
          ),
          const SizedBox(height: 20),
          const _FieldLabel(text: 'CONFIRMAR SENHA'),
          const SizedBox(height: 8),
          _ConfirmPasswordField(
            controller: _registerConfirmPasswordController,
            passwordController: _registerPasswordController,
            isVisible: _isConfirmPasswordVisible,
            onToggle: () => setState(() {
              _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
            }),
          ),
          const SizedBox(height: 24),
          _GradientButton(
            label: 'Criar conta',
            isLoading: isLoading,
            onPressed: () => _handleSignUp(context),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink() {
    final bool isLoginTab = _tabController.index == 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isLoginTab ? 'Novo por aqui? ' : 'Já tem conta? ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        GestureDetector(
          onTap: () {
            _tabController.animateTo(isLoginTab ? 1 : 0);
          },
          child: Text(
            isLoginTab ? 'Crie sua conta agora' : 'Faça login',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ],
    );
  }

  void _handleStateChange(BuildContext context, AuthState state) {
    state.maybeMap(
      authenticated: (_) => widget.onAuthSuccess(),
      error: (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.failure.message),
            backgroundColor: AppColors.error,
          ),
        );
      },
      orElse: () {},
    );
  }

  void _handleSignIn(BuildContext context) {
    if (_loginFormKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            AuthEvent.signInWithEmail(
              email: _loginEmailController.text.trim(),
              password: _loginPasswordController.text,
            ),
          );
    }
  }

  void _handleSignUp(BuildContext context) {
    if (_registerFormKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            AuthEvent.signUpWithEmail(
              email: _registerEmailController.text.trim(),
              password: _registerPasswordController.text,
              fullName: _registerNameController.text.trim(),
            ),
          );
    }
  }

  void _handleGoogleSignIn(BuildContext context) {
    context.read<AuthBloc>().add(const AuthEvent.signInWithGoogle());
  }

  Future<void> _handleForgotPassword(BuildContext context) async {
    final String email = _loginEmailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Informe seu email no campo acima para recuperar a senha.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    if (!email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Informe um email válido.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    final SendPasswordResetEmail sendReset = getIt<SendPasswordResetEmail>();
    final String? redirectTo = resolvePasswordResetRedirectUrl();
    final result = await sendReset(
      SendPasswordResetEmailParams(
        email: email,
        redirectTo: redirectTo,
      ),
    );
    if (!context.mounted) {
      return;
    }
    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(failure.message),
            backgroundColor: AppColors.error,
          ),
        );
      },
      (_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Se existir uma conta com esse email, você receberá um link '
              'para redefinir a senha.',
            ),
          ),
        );
      },
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: Text(
            AppConstants.appName,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Veja seus gastos em segundos \nControle financeiro inteligente com IA.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _AuthCard extends StatelessWidget {
  final TabController tabController;
  final Widget loginForm;
  final Widget registerForm;
  final bool isLoading;
  final VoidCallback onGoogleSignIn;
  final bool showCloseButton;
  final VoidCallback onClose;

  const _AuthCard({
    required this.tabController,
    required this.loginForm,
    required this.registerForm,
    required this.isLoading,
    required this.onGoogleSignIn,
    required this.showCloseButton,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      color: Colors.transparent,
      elevation: 8,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A2E28) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.05),
              blurRadius: 40,
              offset: const Offset(0, 20),
            ),
          ],
          border: Border.all(
            color: isDark
                ? const Color(0xFF334155).withValues(alpha: 0.3)
                : AppColors.border.withValues(alpha: 0.15),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
             
              _TabSwitcher(controller: tabController),
              const SizedBox(height: 28),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: tabController.index == 0
                    ? KeyedSubtree(
                        key: const ValueKey('login'),
                        child: loginForm,
                      )
                    : KeyedSubtree(
                        key: const ValueKey('register'),
                        child: registerForm,
                      ),
              ),
              const SizedBox(height: 28),
              const _Divider(),
              const SizedBox(height: 28),
              _GoogleButton(
                isLoading: isLoading,
                onPressed: onGoogleSignIn,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabSwitcher extends StatelessWidget {
  final TabController controller;

  const _TabSwitcher({required this.controller});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F1F1A) : const Color(0xFFEEF5F3),
        borderRadius: BorderRadius.circular(999),
      ),
      child: TabBar(
        controller: controller,
        indicator: BoxDecoration(
          color: isDark ? const Color(0xFF1A2E28) : Colors.white,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textSecondary,
        labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
        unselectedLabelStyle:
            Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
        tabs: const [
          Tab(text: 'Entrar', height: 40),
          Tab(text: 'Cadastrar', height: 40),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: AppColors.textSecondary,
            ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  final TextEditingController controller;

  const _EmailField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        hintText: 'seu@email.com',
        suffixIcon: const Icon(Icons.mail_outlined, size: 20),
        filled: true,
        fillColor: isDark ? const Color(0xFF0F1F1A) : const Color(0xFFE8EFED),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: isDark
                ? const Color(0xFF334155).withValues(alpha: 0.2)
                : const Color(0xFFBCCAC3).withValues(alpha: 0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
      validator: (String? value) {
        if (value == null || value.isEmpty) return 'Informe seu email';
        if (!value.contains('@')) return 'Email inválido';
        return null;
      },
    );
  }
}

class _PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool isVisible;
  final VoidCallback onToggle;

  const _PasswordField({
    required this.controller,
    required this.isVisible,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        hintText: '••••••••',
        suffixIcon: IconButton(
          tooltip: isVisible ? 'Ocultar senha' : 'Mostrar senha',
          icon: Icon(
            isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            size: 20,
          ),
          onPressed: onToggle,
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF0F1F1A) : const Color(0xFFE8EFED),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: isDark
                ? const Color(0xFF334155).withValues(alpha: 0.2)
                : const Color(0xFFBCCAC3).withValues(alpha: 0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
      validator: (String? value) {
        if (value == null || value.isEmpty) return 'Informe sua senha';
        if (value.length < 6) return 'Mínimo 6 caracteres';
        return null;
      },
    );
  }
}

class _NameField extends StatelessWidget {
  final TextEditingController controller;

  const _NameField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        hintText: 'Seu nome completo',
        suffixIcon: const Icon(Icons.person_outlined, size: 20),
        filled: true,
        fillColor: isDark ? const Color(0xFF0F1F1A) : const Color(0xFFE8EFED),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: isDark
                ? const Color(0xFF334155).withValues(alpha: 0.2)
                : const Color(0xFFBCCAC3).withValues(alpha: 0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
      validator: (String? value) {
        if (value == null || value.isEmpty) return 'Informe seu nome';
        return null;
      },
    );
  }
}

class _ConfirmPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final TextEditingController passwordController;
  final bool isVisible;
  final VoidCallback onToggle;

  const _ConfirmPasswordField({
    required this.controller,
    required this.passwordController,
    required this.isVisible,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        hintText: '••••••••',
        suffixIcon: IconButton(
          tooltip: isVisible ? 'Ocultar senha' : 'Mostrar senha',
          icon: Icon(
            isVisible
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            size: 20,
          ),
          onPressed: onToggle,
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF0F1F1A) : const Color(0xFFE8EFED),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: isDark
                ? const Color(0xFF334155).withValues(alpha: 0.2)
                : const Color(0xFFBCCAC3).withValues(alpha: 0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
      validator: (String? value) {
        if (value != passwordController.text) {
          return 'Senhas não conferem';
        }
        return null;
      },
    );
  }
}

class _GradientButton extends StatelessWidget {
  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  const _GradientButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isLoading ? null : onPressed,
            borderRadius: BorderRadius.circular(999),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      label,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: AppColors.border.withValues(alpha: 0.3),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OU CONTINUE COM',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                  color: AppColors.textSecondary,
                ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: AppColors.border.withValues(alpha: 0.3),
          ),
        ),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;

  const _GoogleButton({
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: isDark ? const Color(0xFF1A2E28) : Colors.white,
          side: BorderSide(
            color: isDark
                ? const Color(0xFF334155).withValues(alpha: 0.3)
                : AppColors.border.withValues(alpha: 0.3),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CustomPaint(painter: _GoogleLogoPainter()),
            ),
            const SizedBox(width: 12),
            Text(
              'Continuar com Google',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double scale = w / 24;
    final Paint bluePaint = Paint()..color = const Color(0xFF4285F4);
    final Path bluePath = Path()
      ..moveTo(22.56 * scale, 12.25 * scale)
      ..cubicTo(
        22.56 * scale,
        11.47 * scale,
        22.49 * scale,
        10.72 * scale,
        22.36 * scale,
        10.0 * scale,
      )
      ..lineTo(12.0 * scale, 10.0 * scale)
      ..lineTo(12.0 * scale, 14.26 * scale)
      ..lineTo(17.92 * scale, 14.26 * scale)
      ..cubicTo(
        17.66 * scale,
        15.63 * scale,
        16.88 * scale,
        16.79 * scale,
        15.71 * scale,
        17.57 * scale,
      )
      ..lineTo(15.71 * scale, 20.34 * scale)
      ..lineTo(19.28 * scale, 20.34 * scale)
      ..cubicTo(
        21.36 * scale,
        18.42 * scale,
        22.56 * scale,
        15.6 * scale,
        22.56 * scale,
        12.25 * scale,
      )
      ..close();
    canvas.drawPath(bluePath, bluePaint);
    final Paint greenPaint = Paint()..color = const Color(0xFF34A853);
    final Path greenPath = Path()
      ..moveTo(12.0 * scale, 23.0 * scale)
      ..cubicTo(
        14.97 * scale,
        23.0 * scale,
        17.46 * scale,
        22.02 * scale,
        19.28 * scale,
        20.34 * scale,
      )
      ..lineTo(15.71 * scale, 17.57 * scale)
      ..cubicTo(
        14.73 * scale,
        18.23 * scale,
        13.48 * scale,
        18.63 * scale,
        12.0 * scale,
        18.63 * scale,
      )
      ..cubicTo(
        9.14 * scale,
        18.63 * scale,
        6.71 * scale,
        16.7 * scale,
        5.84 * scale,
        14.1 * scale,
      )
      ..lineTo(2.18 * scale, 16.94 * scale)
      ..cubicTo(
        3.99 * scale,
        20.53 * scale,
        7.7 * scale,
        23.0 * scale,
        12.0 * scale,
        23.0 * scale,
      )
      ..close();
    canvas.drawPath(greenPath, greenPaint);
    final Paint yellowPaint = Paint()..color = const Color(0xFFFBBC05);
    final Path yellowPath = Path()
      ..moveTo(5.84 * scale, 14.09 * scale)
      ..cubicTo(
        5.62 * scale,
        13.43 * scale,
        5.49 * scale,
        12.73 * scale,
        5.49 * scale,
        12.0 * scale,
      )
      ..cubicTo(
        5.49 * scale,
        11.27 * scale,
        5.62 * scale,
        10.57 * scale,
        5.84 * scale,
        9.91 * scale,
      )
      ..lineTo(5.84 * scale, 7.07 * scale)
      ..lineTo(2.18 * scale, 7.07 * scale)
      ..cubicTo(
        1.43 * scale,
        8.55 * scale,
        1.0 * scale,
        10.22 * scale,
        1.0 * scale,
        12.0 * scale,
      )
      ..cubicTo(
        1.0 * scale,
        13.78 * scale,
        1.43 * scale,
        15.45 * scale,
        2.18 * scale,
        16.93 * scale,
      )
      ..lineTo(5.84 * scale, 14.09 * scale)
      ..close();
    canvas.drawPath(yellowPath, yellowPaint);
    final Paint redPaint = Paint()..color = const Color(0xFFEA4335);
    final Path redPath = Path()
      ..moveTo(12.0 * scale, 5.38 * scale)
      ..cubicTo(
        13.62 * scale,
        5.38 * scale,
        15.06 * scale,
        5.94 * scale,
        16.21 * scale,
        7.02 * scale,
      )
      ..lineTo(19.36 * scale, 3.87 * scale)
      ..cubicTo(
        17.45 * scale,
        2.09 * scale,
        14.97 * scale,
        1.0 * scale,
        12.0 * scale,
        1.0 * scale,
      )
      ..cubicTo(
        7.7 * scale,
        1.0 * scale,
        3.99 * scale,
        3.47 * scale,
        2.18 * scale,
        7.07 * scale,
      )
      ..lineTo(5.84 * scale, 9.91 * scale)
      ..cubicTo(
        6.71 * scale,
        7.31 * scale,
        9.14 * scale,
        5.38 * scale,
        12.0 * scale,
        5.38 * scale,
      )
      ..close();
    canvas.drawPath(redPath, redPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
