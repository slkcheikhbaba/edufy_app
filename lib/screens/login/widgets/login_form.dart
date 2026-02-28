import 'package:flutter/material.dart';
import '../../../themes/app_styles.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';
import 'social_button.dart';

class LoginForm extends StatelessWidget {
  LoginForm({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      transform: Matrix4.translationValues(0, -80, 0),
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: AppStyles.cardDecoration,
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          CustomTextField(
            controller: emailController,
            label: 'Adresse e-mail',
            icon: Icons.email,
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: passwordController,
            label: 'Mot de passe',
            icon: Icons.lock,
            isPassword: true,
            hasSuffixIcon: true,
          ),
          _buildForgotPassword(),
          const SizedBox(height: 16),
          CustomButton(
            text: 'Se connecter',
            onPressed: () {},
            isGradient: true,
          ),
          _buildDivider(),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              SocialButton(type: SocialButtonType.google),
              SizedBox(width: 24),
              SocialButton(type: SocialButtonType.facebook),
              SizedBox(width: 24),
              SocialButton(type: SocialButtonType.github),
              SizedBox(width: 24),
              SocialButton(type: SocialButtonType.linkedin),
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      children: [
        Text('Bienvenue !', style: AppStyles.welcomeTitle),
        SizedBox(height: 6),
        Text(
          'Saisissez vos informations ci-dessous',
          style: AppStyles.subtitle,
        ),
      ],
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        child: const Text('Mot de passe oublié ?', style: AppStyles.linkText),
      ),
    );
  }

  Widget _buildDivider() {
    return const Column(
      children: [
        SizedBox(height: 28),
        Row(
          children: [
            Expanded(child: Divider(thickness: 1)),
            SizedBox(width: 8),
            Text(
              'Ou connectez-vous avec',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(width: 8),
            Expanded(child: Divider(thickness: 1)),
          ],
        ),
        SizedBox(height: 24),
      ],
    );
  }
}
