// // import 'package:flutter/material.dart';
// // import '../theme/app_theme.dart';
// //
// // class LoginPage extends StatefulWidget {
// //   final VoidCallback onLoginSuccess;
// //   final VoidCallback onSwitchToSignUp;
// //
// //   const LoginPage({super.key, required this.onLoginSuccess, required this.onSwitchToSignUp});
// //
// //   @override
// //   State<LoginPage> createState() => _LoginPageState();
// // }
// //
// // class _LoginPageState extends State<LoginPage> {
// //   final _formKey = GlobalKey<FormState>();
// //   final TextEditingController _emailController = TextEditingController();
// //   final TextEditingController _passwordController = TextEditingController();
// //
// //   @override
// //   void dispose() {
// //     _emailController.dispose();
// //     _passwordController.dispose();
// //     super.dispose();
// //   }
// //
// //   void _login() {
// //     if (_formKey.currentState?.validate() ?? false) {
// //       widget.onLoginSuccess();
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Please fill the details")),
// //       );
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final scheme = AppTheme.lightTheme.colorScheme;
// //
// //     return Form(
// //       key: _formKey,
// //       child: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           TextFormField(
// //             controller: _emailController,
// //             decoration: InputDecoration(
// //               labelText: "Email",
// //               filled: true,
// //               fillColor: scheme.surface,
// //               border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
// //             ),
// //             validator: (value) => value == null || value.isEmpty ? 'Please enter email' : null,
// //           ),
// //           const SizedBox(height: 16),
// //           TextFormField(
// //             controller: _passwordController,
// //             obscureText: true,
// //             decoration: InputDecoration(
// //               labelText: "Password",
// //               filled: true,
// //               fillColor: scheme.surface,
// //               border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
// //             ),
// //             validator: (value) => value == null || value.isEmpty ? 'Please enter password' : null,
// //           ),
// //           const SizedBox(height: 20),
// //           ElevatedButton(
// //             onPressed: _login,
// //             style: ElevatedButton.styleFrom(
// //               backgroundColor: scheme.primary,
// //               foregroundColor: scheme.onPrimary,
// //               padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
// //               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //             ),
// //             child: const Text("Login"),
// //           ),
// //           TextButton(
// //             onPressed: widget.onSwitchToSignUp,
// //             child: const Text("Don't have an account? Sign Up"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
//
//
//
// import 'package:flutter/material.dart';
//
// class LoginForm extends StatefulWidget {
//   final VoidCallback onSwitchToSignUp;
//   const LoginForm({super.key, required this.onSwitchToSignUp});
//
//   @override
//   State<LoginForm> createState() => _LoginFormState();
// }
//
// class _LoginFormState extends State<LoginForm> {
//   bool _isPasswordObscured = true;
//
//   @override
//   Widget build(BuildContext context) {
//     // Use ListView so form scrolls on small screens
//     return ListView(
//       key: const ValueKey('loginFormList'),
//       shrinkWrap: true,
//       children: [
//         const SizedBox(height: 16),
//         const Text("Email",
//             style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
//         const SizedBox(height: 8),
//         const TextField(
//           decoration: InputDecoration(
//             hintText: 'demo@email.com',
//             prefixIcon: Icon(Icons.email_outlined),
//           ),
//           keyboardType: TextInputType.emailAddress,
//         ),
//         const SizedBox(height: 20),
//         const Text("Password",
//             style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
//         const SizedBox(height: 8),
//         TextField(
//           obscureText: _isPasswordObscured,
//           decoration: InputDecoration(
//             hintText: 'enter your password',
//             prefixIcon: const Icon(Icons.lock_outline),
//             suffixIcon: IconButton(
//               icon: Icon(_isPasswordObscured
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined),
//               onPressed: () {
//                 setState(() => _isPasswordObscured = !_isPasswordObscured);
//               },
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text('Remember Me', style: TextStyle(color: Colors.grey[600])),
//             TextButton(
//               onPressed: () {},
//               child: const Text(
//                 'Forgot Password?',
//                 style: TextStyle(color: Color(0xFFF47C7C)),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 20),
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton(
//             onPressed: () {},
//             style: ElevatedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               backgroundColor: const Color(0xFF6A84FF),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child:
//             const Text('Login', style: TextStyle(fontSize: 18, color: Colors.white)),
//           ),
//         ),
//         const SizedBox(height: 16),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text("Don't have an Account?"),
//             TextButton(
//               onPressed: widget.onSwitchToSignUp,
//               child: const Text('Sign up',
//                   style: TextStyle(
//                       color: Color(0xFF6A84FF), fontWeight: FontWeight.bold)),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';
import '../home_panel.dart'; // adjust path if needed

class LoginForm extends StatefulWidget {
  final VoidCallback onSwitchToSignUp;
  const LoginForm({super.key, required this.onSwitchToSignUp});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isPasswordObscured = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter all details")),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePanel()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const ValueKey('loginFormList'),
      shrinkWrap: true,
      children: [
        const SizedBox(height: 16),
        const Text("Email",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          controller: _emailController,
          decoration: const InputDecoration(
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
          controller: _passwordController,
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
            onPressed: _handleLogin,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: const Color(0xFF6A84FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Login',
                style: TextStyle(fontSize: 18, color: Colors.white)),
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