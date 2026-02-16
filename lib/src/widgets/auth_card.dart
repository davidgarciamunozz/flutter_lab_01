import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'auth_text_field.dart';
import 'auth_button.dart';

class AuthCard extends StatefulWidget {
  final bool isSignUp;

  const AuthCard({
    super.key,
    required this.isSignUp,
  });

  @override
  State<AuthCard> createState() => _AuthCardState();
}

class _AuthCardState extends State<AuthCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: handle authentication
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: const RoundedRectangleBorder(),
      color: widget.isSignUp
          ? const Color(0xFFE2F2E8)
          : const Color(0xFFF4E1E7),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image: full-width edge-to-edge for sign up,
                  // centered within padding for sign in
                  if (widget.isSignUp)
                    Padding(
                      padding: const EdgeInsets.only(top: 32),
                      child: SizedBox(
                        width: double.infinity,
                        height: 420,
                        child: Image.asset(
                          'assets/sign_up_img.png',
                          fit: BoxFit.contain,
                          alignment: Alignment.centerRight,
                        ),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(top:70),
                      child: SizedBox(
                        width: double.infinity,
                        height: 300,
                        child: Image.asset(
                          'assets/sign_in_img.png',
                          fit: BoxFit.contain,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                    ),
                  // Form content
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      40,
                      widget.isSignUp ? 24 : 16,
                      40,
                      32,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _AuthCardHeader(isSignUp: widget.isSignUp),
                          const SizedBox(height: 32),
                          if (widget.isSignUp) ...[
                            AuthTextField(
                              label: 'Full Name',
                              hint: 'Full Name',
                              controller: _nameController,
                              suffixIcon: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Image.asset('assets/icons/pfp.png', width: 26, height: 26),
                            ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                          ],
                          AuthTextField(
                            label: 'Email Address',
                            hint: 'Email Address',
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Image.asset('assets/icons/mail_icon.png', width: 26, height: 26),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
                                  .hasMatch(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          AuthTextField(
                            label: 'Password',
                            hint: 'Password',
                            controller: _passwordController,
                            obscureText: true,
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Image.asset('assets/icons/lock_icon.png', width: 26, height: 26),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 32),
                          AuthButton(
                            label: widget.isSignUp ? 'Sign up' : 'Login',
                            onPressed: _onSubmit,
                          ),
                          if (!widget.isSignUp) ...[
                            const SizedBox(height: 12),
                            _GoogleButton(),
                          ],
                          const SizedBox(height: 20),
                          _AuthCardFooter(isSignUp: widget.isSignUp),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GoogleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.black, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          backgroundColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                'assets/icons/google.png',
                width: 35,
                height: 35,
              ),
            ),
            Text(
              'Continue with Google',
              style: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthCardFooter extends StatelessWidget {
  final bool isSignUp;

  const _AuthCardFooter({required this.isSignUp});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isSignUp
          ? MainAxisAlignment.start
          : MainAxisAlignment.spaceBetween,
      children: [
        if (!isSignUp)
          Text(
            "I don't have an account",
            style: GoogleFonts.montserrat(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        Text(
          isSignUp ? 'I already have an account' : 'Forgot password?',
          style: GoogleFonts.montserrat(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

class _AuthCardHeader extends StatelessWidget {
  final bool isSignUp;

  const _AuthCardHeader({required this.isSignUp});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isSignUp ? 'Let\'s Start' : 'Welcome Back!',
          style: GoogleFonts.montserrat(
            fontSize: 60,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: isSignUp ? const Color(0xFFC0D0C6) : const Color(0xFFDCC2CA),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          isSignUp
              ? 'Please provide your data'
              : 'Sign in with email and password, or with your social media profile',
          style: GoogleFonts.montserrat(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
      ],
    );
  }
}
