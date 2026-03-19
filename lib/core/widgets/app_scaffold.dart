import 'package:flutter/material.dart';
import 'package:finance_ai/core/widgets/app_header.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final String userName;
  final String? planType;
  final String? avatarUrl;
  final VoidCallback? onProfileTap;
  final bool showLoginButton;
  final bool showSearchBar;
  final bool showUploadButton;
  final VoidCallback? onUploadTap;

  const AppScaffold({
    super.key,
    required this.body,
    this.userName = '',
    this.planType,
    this.avatarUrl,
    this.onProfileTap,
    this.showLoginButton = false,
    this.showSearchBar = false,
    this.showUploadButton = false,
    this.onUploadTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppHeader(
            userName: userName.isNotEmpty ? userName : null,
            avatarUrl: avatarUrl,
            onProfileTap: onProfileTap,
            showLoginButton: showLoginButton,
            showSearchBar: showSearchBar,
            showUploadButton: showUploadButton,
            onUploadTap: onUploadTap,
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}
