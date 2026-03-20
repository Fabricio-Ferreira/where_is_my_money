import 'dart:async';

import 'package:flutter/material.dart';
import 'package:finance_ai/core/constants/app_constants.dart';
import 'package:finance_ai/core/theme/app_colors.dart';
import 'package:finance_ai/core/widgets/logged_in_user_header_pill.dart';
import 'package:finance_ai/core/widgets/login_dropdown_controller.dart';
import 'package:finance_ai/features/auth/domain/entities/user_entity.dart';
import 'package:finance_ai/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:finance_ai/features/auth/presentation/widgets/auth_form_panel.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String? userName;
  final String? planType;
  final String? avatarUrl;
  final VoidCallback? onProfileTap;
  final bool showLoginButton;
  final bool showSearchBar;
  final bool showUploadButton;
  final VoidCallback? onUploadTap;
  final LoginDropdownController? loginDropdownController;
  final UserEntity? authenticatedUser;
  final AuthBloc? authBloc;
  final VoidCallback? onMyAnalysesTap;
  final VoidCallback? onStartTap;
  final VoidCallback? onSignOut;

  const AppHeader({
    super.key,
    this.userName,
    this.planType,
    this.avatarUrl,
    this.onProfileTap,
    this.showLoginButton = false,
    this.showSearchBar = false,
    this.showUploadButton = false,
    this.onUploadTap,
    this.loginDropdownController,
    this.authenticatedUser,
    this.authBloc,
    this.onMyAnalysesTap,
    this.onStartTap,
    this.onSignOut,
  });

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool isWide = width > 600;
    return Container(
      height: 80,
      decoration: const BoxDecoration(color: Colors.transparent),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 24 : 16,
        ),
        child: Row(
          children: [
            const _LogoBadge(),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                AppConstants.appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF1E293B),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (showSearchBar && isWide) ...[
              const _SearchBar(),
              const SizedBox(width: 24),
            ],
            if (showUploadButton && onUploadTap != null)
              _UploadButton(onTap: onUploadTap!, compact: !isWide),
            if (showUploadButton && onUploadTap != null)
              SizedBox(width: isWide ? 16 : 8),
            if (showLoginButton && authenticatedUser != null) ...[
              LoggedInUserHeaderPill(
                user: authenticatedUser!,
                onMyAnalysesTap: onMyAnalysesTap ?? () {},
                onStartTap: onStartTap ?? () {},
                onSignOut: onSignOut ?? () {},
              ),
            ] else if (showLoginButton)
              _LoginDropdownButton(
                controller: loginDropdownController,
                authBloc: authBloc,
              ),
            if (showUploadButton || userName != null) ...[
              const SizedBox(width: 24),
              _UserAvatar(
                avatarUrl: avatarUrl,
                userName: userName ?? 'Usuário',
                onTap: onProfileTap,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  const _LogoBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Icon(
        Icons.account_balance_wallet,
        color: Colors.white,
        size: 24,
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: 256,
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search transactions...',
          prefixIcon: Icon(
            Icons.search,
            size: 20,
            color: AppColors.textSecondary,
          ),
          filled: true,
          fillColor: isDark ? const Color(0xFF1E293B) : Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
        ),
      ),
    );
  }
}

class _UploadButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool compact;

  const _UploadButton({required this.onTap, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.accent,
      borderRadius: BorderRadius.circular(8),
      elevation: 2,
      shadowColor: AppColors.accent.withValues(alpha: 0.2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 12 : 20,
            vertical: compact ? 8 : 10,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_upload,
                color: Colors.white,
                size: 18,
              ),
              if (!compact) ...[
                const SizedBox(width: 8),
                Text(
                  'Upload Extract',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginDropdownButton extends StatefulWidget {
  final LoginDropdownController? controller;
  final AuthBloc? authBloc;

  const _LoginDropdownButton({
    this.controller,
    this.authBloc,
  });

  @override
  State<_LoginDropdownButton> createState() => _LoginDropdownButtonState();
}

class _LoginDropdownButtonState extends State<_LoginDropdownButton>
    with SingleTickerProviderStateMixin {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    widget.controller?.attach(_ensureOpen);
  }

  @override
  void dispose() {
    widget.controller?.detach();
    _animationController.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  void _ensureOpen() {
    if (_overlayEntry == null) {
      _openOverlay();
    }
  }

  @override
  void didUpdateWidget(covariant _LoginDropdownButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.detach();
      widget.controller?.attach(_ensureOpen);
    }
    if (oldWidget.authBloc != widget.authBloc && _overlayEntry != null) {
      _closeOverlay();
    }
  }

  Future<void> _closeOverlay() async {
    if (_overlayEntry == null) return;
    await _animationController.reverse();
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() {});
    }
  }

  void _toggleOverlay() {
    if (_overlayEntry != null) {
      _closeOverlay();
    } else {
      _openOverlay();
    }
  }

  void _openOverlay() {
    final OverlayState? overlayState = Overlay.maybeOf(context);
    if (overlayState == null) {
      return;
    }
    final AuthBloc? bloc = widget.authBloc;
    _overlayEntry = OverlayEntry(
      builder: (BuildContext overlayContext) {
        return _LoginDropdownOverlay(
          layerLink: _layerLink,
          animation: _animationController,
          authBloc: bloc,
          onBarrierTap: _closeOverlay,
          onAuthSuccess: _closeOverlay,
          onClose: _closeOverlay,
        );
      },
    );
    overlayState.insert(_overlayEntry!);
    _animationController.forward(from: 0);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return CompositedTransformTarget(
      link: _layerLink,
      child: Card(
        color: Colors.transparent,
        elevation: 4,
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF064E3B).withValues(alpha: 0.5)
                : Colors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: isDark
                  ? const Color(0xFF047857).withValues(alpha: 0.5)
                  : const Color(0xFFE2E8F0),
            ),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              onTap: _toggleOverlay,
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Entrar',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      _overlayEntry != null ? Icons.expand_less : Icons.expand_more,
                      size: 18,
                      color: Theme.of(context).textTheme.bodySmall?.color,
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
}

class _LoginDropdownOverlay extends StatelessWidget {
  final LayerLink layerLink;
  final Animation<double> animation;
  final AuthBloc? authBloc;
  final Future<void> Function() onBarrierTap;
  final Future<void> Function() onAuthSuccess;
  final Future<void> Function() onClose;

  const _LoginDropdownOverlay({
    required this.layerLink,
    required this.animation,
    required this.authBloc,
    required this.onBarrierTap,
    required this.onAuthSuccess,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double maxPanelW = screenW < 500 ? screenW - 16 : 420.0;
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              onBarrierTap();
            },
            child: const ColoredBox(color: Color(0x01000000)),
          ),
        ),
        CompositedTransformFollower(
          link: layerLink,
          showWhenUnlinked: false,
          targetAnchor: Alignment.bottomRight,
          followerAnchor: Alignment.topRight,
          offset: const Offset(0, 8),
          child: AnimatedBuilder(
            animation: animation,
            builder: (BuildContext context, Widget? child) {
              return Opacity(
                opacity: animation.value,
                child: Transform.translate(
                  offset: Offset(0, -8 + 8 * animation.value),
                  child: child,
                ),
              );
            },
            child: Material(
              color: Colors.transparent,
              child: GestureDetector(
                onTap: () {},
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: maxPanelW,
                    maxHeight: MediaQuery.sizeOf(context).height * 0.88,
                  ),
                  child: SingleChildScrollView(
                    child: AuthFormPanel(
                      authBloc: authBloc,
                      showBrandHeader: false,
                      showFooterLink: true,
                      showCloseButton: true,
                      onAuthSuccess: () {
                        unawaited(onAuthSuccess());
                      },
                      onClose: () {
                        unawaited(onClose());
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _UserAvatar extends StatelessWidget {
  final String? avatarUrl;
  final String userName;
  final VoidCallback? onTap;

  const _UserAvatar({
    this.avatarUrl,
    required this.userName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 20,
        backgroundColor: const Color(0xFFE2E8F0),
        backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
        child: avatarUrl == null
            ? Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              )
            : null,
      ),
    );
  }
}
