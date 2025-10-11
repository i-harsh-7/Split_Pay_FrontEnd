// import 'package:flutter/material.dart';
// import '../theme/app_theme.dart';
// import '../auth/login.dart';
// import '../auth/sign_up.dart';
// import '../home_panel.dart';
// import '../widgets/wavy_header.dart';
//
// class WelcomeScreen extends StatelessWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final scheme = AppTheme.lightTheme.colorScheme;
//
//     return Scaffold(
//       backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
//       body: Column(
//         children: [
//           const WavyHeader(heightFactor: 0.30),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(32.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Welcome',
//                     style: TextStyle(
//                       fontSize: 36,
//                       fontWeight: FontWeight.bold,
//                       color: scheme.onSurface,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     'Lorem ipsum dolor sit amet consectetur.\nLorem id sit',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: scheme.onSurface.withValues(alpha: 0.7),
//                       height: 1.5,
//                     ),
//                   ),
//                   const Spacer(),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (_) => const AuthScreen()),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         shape: const CircleBorder(),
//                         padding: const EdgeInsets.all(20),
//                         backgroundColor: scheme.primary,
//                         foregroundColor: scheme.onPrimary,
//                       ),
//                       child: const Icon(Icons.arrow_forward),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class AuthScreen extends StatefulWidget {
//   const AuthScreen({super.key});
//
//   @override
//   State<AuthScreen> createState() => _AuthScreenState();
// }
//
// class _AuthScreenState extends State<AuthScreen> {
//   bool _isLoginView = true;
//
//   void _toggleView() {
//     setState(() => _isLoginView = !_isLoginView);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             WavyHeader(
//               title: _isLoginView ? 'Sign in' : 'Sign up',
//               heightFactor: 0.25,
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 32.0),
//               child: AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 400),
//                 child: _isLoginView
//                     ? LoginPage(
//                   key: const ValueKey('loginForm'),
//                   onLoginSuccess: () {
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => MainScreen(isDarkMode: false, onToggleDarkMode: (_) {}),
//                       ),
//                     );
//                   },
//                   onSwitchToSignUp: _toggleView,
//                 )
//                     : SignUpPage(
//                   key: const ValueKey('signUpForm'),
//                   onSignUpSuccess: () {
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => MainScreen(isDarkMode: false, onToggleDarkMode: (_) {}),
//                       ),
//                     );
//                   },
//                   onSwitchToLogin: _toggleView,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }







import 'package:flutter/material.dart';
import 'auth/login.dart';
import 'auth/sign_up.dart';
import 'widgets/wavy_header.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header takes ~30% of screen with wallet icon
          const WavyHeader(heightFactor: 0.30),
          // Bottom white section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Lorem ipsum dolor sit amet consectetur.\nLorem id sit',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AuthScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(20),
                        backgroundColor: const Color(0xFF6A84FF),
                      ),
                      child: const Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLoginView = true;

  void _toggleView() {
    setState(() {
      _isLoginView = !_isLoginView;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header shrinks to ~25% and shows animated title
            WavyHeader(
              title: _isLoginView ? 'Sign in' : 'Sign up',
              heightFactor: 0.25,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  final offsetAnimation = Tween<Offset>(
                    begin: Offset(
                      child.key == const ValueKey('loginForm') ? -1.0 : 1.0,
                      0.0,
                    ),
                    end: Offset.zero,
                  ).animate(animation);
                  return ClipRect(
                    child: FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: offsetAnimation,
                        child: child,
                      ),
                    ),
                  );
                },
                child: _isLoginView
                    ? LoginForm(
                  key: const ValueKey('loginForm'),
                  onSwitchToSignUp: _toggleView,
                )
                    : SignUpForm(
                  key: const ValueKey('signUpForm'),
                  onSwitchToLogin: _toggleView,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}