import 'package:flutter/material.dart';
import '../../../themes/app_colors.dart';
import '../../../utils/constants.dart';

enum SocialButtonType { google, facebook, github, linkedin }

class SocialButton extends StatelessWidget {
  final SocialButtonType type;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.type,
    this.onTap = _defaultOnTap,
  });

  static void _defaultOnTap() {}

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
          ),
          child: Center(child: _buildIcon()),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    switch (type) {
      case SocialButtonType.google:
        return Image.network(Constants.googleIconUrl, width: 34, height: 34);
      case SocialButtonType.facebook:
        return Image.network(Constants.facebookIconUrl, width: 34, height: 34);
      case SocialButtonType.github:
        return Image.network(Constants.githubIconUrl, width: 34, height: 34);
      case SocialButtonType.linkedin:
        return Image.network(Constants.linkedinIconUrl, width: 34, height: 34);
    }
  }
}
