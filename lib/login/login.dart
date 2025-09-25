import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  final VoidCallback onSwitchToSignUp;
  const LoginForm({super.key, required this.onSwitchToSignUp});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    // Use ListView so form scrolls on small screens
    return ListView(
      key: const ValueKey('loginFormList'),
      shrinkWrap: true,
      children: [
        const SizedBox(height: 16),
        const Text("Email",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        const SizedBox(height: 8),
        const TextField(
          decoration: InputDecoration(
            hintText: 'demo@email.com',
            prefixIcon: Icon(Icons.email_outlined),
          ),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        const Text("Password",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          obscureText: _isPasswordObscured,
          decoration: InputDecoration(
            hintText: 'enter your password',
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(_isPasswordObscured
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined),
              onPressed: () {
                setState(() => _isPasswordObscured = !_isPasswordObscured);
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Remember Me', style: TextStyle(color: Colors.grey[600])),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Forgot Password?',
                style: TextStyle(color: Color(0xFFF47C7C)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: const Color(0xFF6A84FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child:
            const Text('Login', style: TextStyle(fontSize: 18, color: Colors.white)),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Don't have an Account?"),
            TextButton(
              onPressed: widget.onSwitchToSignUp,
              child: const Text('Sign up',
                  style: TextStyle(
                      color: Color(0xFF6A84FF), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ],
    );
  }
}