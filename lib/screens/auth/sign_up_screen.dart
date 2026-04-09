import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'widgets/auth_header.dart';
import 'widgets/auth_tabs.dart';
import 'widgets/social_auth_button.dart';
import 'widgets/divider_text.dart';
import 'widgets/auth_primary_button.dart';
import 'widgets/bottom_text.dart';
import 'widgets/auth_validator.dart';
import 'widgets/auth_text_field.dart';
import '../welcome/welcome_screen.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with SingleTickerProviderStateMixin {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;
  bool isSignInSelected = false;
  bool isLoading = false;

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';

    if (name.isEmpty) {
      return 'Name is required';
    }

    if (name.length < 3) {
      return 'Name must be at least 3 characters';
    }

    return null;
  }

  String? _validateConfirmPassword(String? value) {
    final confirmPassword = value?.trim() ?? '';
    final password = passwordController.text.trim();

    if (confirmPassword.isEmpty) {
      return 'Confirm password is required';
    }

    if (confirmPassword != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  void _validateAndSignUp() async {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      setState(() {
        autoValidateMode = AutovalidateMode.onUserInteraction;
      });
      return;
    }

    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const WelcomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF020B1D),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 390),
              child: Stack(
                children: [
                  Positioned(
                    left: -60,
                    top: 160,
                    child: IgnorePointer(
                      child: Container(
                        width: 220,
                        height: 220,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Color(0x2232D4FF),
                              Color(0x1132D4FF),
                              Colors.transparent,
                            ],
                            stops: [0.0, 0.55, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -50,
                    top: 80,
                    child: IgnorePointer(
                      child: Container(
                        width: 220,
                        height: 220,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Color(0x225B3DF5),
                              Color(0x115B3DF5),
                              Colors.transparent,
                            ],
                            stops: [0.0, 0.55, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _backButton(context),
                        const SizedBox(height: 26),
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: SlideTransition(
                            position: _slideAnimation,
                            child: _authCard(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _backButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: const Row(
        children: [
          Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF8A93A8),
            size: 16,
          ),
          SizedBox(width: 6),
          Text(
            'Back to Login',
            style: TextStyle(
              color: Color(0xFF8A93A8),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _authCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF11192C),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFF2A334A),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const AuthHeader(),
          const SizedBox(height: 22),
          AuthTabs(
            isSignInSelected: isSignInSelected,
            onSignInTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
              );
            },
            onSignUpTap: () {},
          ),
          const SizedBox(height: 18),
          SocialAuthButton(
            text: 'Continue with Google',
            icon: Image.asset(
              'assets/icons/google.png',
              width: 20,
              height: 20,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Google Sign-Up coming soon'),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          SocialAuthButton(
            text: 'Continue with Apple',
            icon: const Icon(
              Icons.apple,
              color: Colors.black,
              size: 22,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Apple Sign-Up coming soon'),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const DividerText(),
          const SizedBox(height: 18),
          Form(
            key: _formKey,
            autovalidateMode: autoValidateMode,
            child: Column(
              children: [
                _nameField(),
                const SizedBox(height: 14),
                _emailField(),
                const SizedBox(height: 14),
                _passwordField(),
                const SizedBox(height: 14),
                _confirmPasswordField(),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AuthPrimaryButton(
            text: 'Create Account',
            onTap: isLoading ? null : _validateAndSignUp,
            isLoading: isLoading,
          ),
          const SizedBox(height: 16),
          BottomText(
            normalText: 'Already have an account? ',
            actionText: 'Sign In →',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _nameField() {
    return AuthTextField(
      controller: nameController,
      hintText: 'Full Name',
      prefixIcon: Icons.person_outline,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      validator: _validateName,
      focusNode: nameFocusNode,
      nextFocusNode: emailFocusNode,
    );
  }

  Widget _emailField() {
    return AuthTextField(
      controller: emailController,
      hintText: 'Email',
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      validator: AuthValidator.validateEmail,
      focusNode: emailFocusNode,
      nextFocusNode: passwordFocusNode,
    );
  }

  Widget _passwordField() {
    return AuthTextField(
      controller: passwordController,
      hintText: 'Password',
      prefixIcon: Icons.lock_outline,
      obscureText: isPasswordHidden,
      textInputAction: TextInputAction.next,
      validator: AuthValidator.validatePassword,
      focusNode: passwordFocusNode,
      nextFocusNode: confirmPasswordFocusNode,
      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            isPasswordHidden = !isPasswordHidden;
          });
        },
        icon: Icon(
          isPasswordHidden
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: const Color(0xFF8A93A8),
        ),
      ),
    );
  }

  Widget _confirmPasswordField() {
    return AuthTextField(
      controller: confirmPasswordController,
      hintText: 'Confirm Password',
      prefixIcon: Icons.lock_outline,
      obscureText: isConfirmPasswordHidden,
      textInputAction: TextInputAction.done,
      validator: _validateConfirmPassword,
      focusNode: confirmPasswordFocusNode,
      onFieldSubmitted: (_) => _validateAndSignUp(),
      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            isConfirmPasswordHidden = !isConfirmPasswordHidden;
          });
        },
        icon: Icon(
          isConfirmPasswordHidden
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: const Color(0xFF8A93A8),
        ),
      ),
    );
  }
}