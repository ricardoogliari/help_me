import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

// ─── Constants ─────────────────────────────────────────────────────────────
const kPrimary = Color(0xFF2BEECD);
const kBgLight = Color(0xFFF6F8F8);
const kBgDark = Color(0xFF10221F);

// ─── Login Screen ──────────────────────────────────────────────────────────
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? kBgDark : kBgLight,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            _TopBar(isDark: isDark),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),

                      // Hero image
                      _HeroImage(),

                      const SizedBox(height: 32),

                      // Header text
                      _HeaderText(isDark: isDark),

                      const SizedBox(height: 32),

                      // Social buttons
                      _FacebookButton(),

                      const SizedBox(height: 32),

                      // Footer
                      _Footer(),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Top Bar ───────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  final bool isDark;
  const _TopBar({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black87;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Back button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE2E8F0),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => Navigator.maybePop(context),
                child: Icon(Icons.arrow_back, color: textColor, size: 20),
              ),
            ),
          ),

          // Title
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 40),
              child: Text(
                'Login',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: textColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Hero Image ────────────────────────────────────────────────────────────
class _HeroImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;
        return Container(
          width: size,
          height: size,
          constraints: const BoxConstraints(maxWidth: 400, maxHeight: 400),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Color(0x4D2BEECD),
                Color(0x1A2BEECD),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.network(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuD51GN8qcRG5fUmn4zNiT5pxlT5mlQ0BdEAqrXouP1D-NiML2f7Dd6gAXq2UkKMJ1Z-8Hrz68JIhbRH6jS9BblcfGKiVSXC0t5nFuyoqj5QoBDnSvQBpOiGbBr8hSgpbxdc_rXp_jVd7WhBDMxx7_b9N5dV_zP_q1duahQWwaf-677AmTf3u_meKQUahjqkIBIp_1H8XgHBnFFWqGJrjQAtiKUxmALy-PeAmmnYURTqzXCGwQ3ANHT7GvmQSMWmcQsb-Uaa-VdNBTnC',
            fit: BoxFit.cover,
            loadingBuilder: (_, child, progress) {
              if (progress == null) return child;
              return Container(
                color: kPrimary.withOpacity(0.1),
                child: const Center(
                  child: CircularProgressIndicator(
                      color: kPrimary, strokeWidth: 2),
                ),
              );
            },
            errorBuilder: (_, __, ___) => Container(
              color: kPrimary.withOpacity(0.1),
              child: const Icon(Icons.image_outlined,
                  color: kPrimary, size: 48),
            ),
          ),
        );
      },
    );
  }
}

// ─── Header Text ───────────────────────────────────────────────────────────
class _HeaderText extends StatelessWidget {
  final bool isDark;
  const _HeaderText({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Welcome Back',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Join our community again. Login with your preferred social account to continue.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            height: 1.55,
            color: isDark
                ? const Color(0xFF94A3B8)
                : const Color(0xFF475569),
          ),
        ),
      ],
    );
  }
}

// ─── Social Buttons ────────────────────────────────────────────────────────

// Facebook
class _FacebookButton extends StatefulWidget {
  @override
  __FacebookButtonState createState() => __FacebookButtonState();
}

class __FacebookButtonState extends State<_FacebookButton> {
  bool _isLoading = false;

  Future<void> _signInWithFacebook(BuildContext context) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Trigger the sign-in flow
      final LoginResult loginResult = await FacebookAuth.instance.login();

      if (loginResult.status == LoginStatus.success) {
        // Create a credential from the access token
        final OAuthCredential credential = FacebookAuthProvider.credential(
          loginResult.accessToken!.tokenString,
        );

        // Once signed in, return the UserCredential
        await FirebaseAuth.instance.signInWithCredential(credential);

        if (context.mounted) {
          Navigator.pushReplacementNamed(context, '/history_list');
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Login failed: ${loginResult.message}')),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Firebase error: ${e.message}')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _SocialButtonBase(
      onTap: _isLoading ? () {} : () => _signInWithFacebook(context),
      backgroundColor: const Color(0xFF1877F2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_isLoading)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          else
            _FacebookLogo(),
          const SizedBox(width: 12),
          Text(
            _isLoading ? 'Signing in...' : 'Continue with Facebook',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _FacebookLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CustomPaint(painter: _FacebookLogoPainter()),
    );
  }
}

class _FacebookLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Outer circle
    final bgPaint = Paint()
      ..color = const Color(0xFF1877F2)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
        Offset(size.width / 2, size.height / 2), size.width / 2, bgPaint);

    // "f" letter
    final path = Path();
    final cx = size.width * 0.58;
    path.moveTo(cx, size.height * 0.42);
    path.lineTo(cx - size.width * 0.13, size.height * 0.42);
    path.lineTo(cx - size.width * 0.13, size.height * 0.35);
    path.quadraticBezierTo(
        cx - size.width * 0.13, size.height * 0.18,
        cx + size.width * 0.05, size.height * 0.18);
    path.lineTo(cx + size.width * 0.18, size.height * 0.18);
    path.lineTo(cx + size.width * 0.18, size.height * 0.32);
    path.lineTo(cx + size.width * 0.08, size.height * 0.32);
    path.quadraticBezierTo(
        cx, size.height * 0.32, cx, size.height * 0.40);
    path.lineTo(cx, size.height * 0.42);
    path.lineTo(cx + size.width * 0.18, size.height * 0.42);
    path.lineTo(cx + size.width * 0.18, size.height * 0.56);
    path.lineTo(cx, size.height * 0.56);
    path.lineTo(cx, size.height * 0.88);
    path.lineTo(cx - size.width * 0.13, size.height * 0.88);
    path.lineTo(cx - size.width * 0.13, size.height * 0.56);
    path.lineTo(cx - size.width * 0.22, size.height * 0.56);
    path.lineTo(cx - size.width * 0.22, size.height * 0.42);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

// Base social button
class _SocialButtonBase extends StatelessWidget {
  final VoidCallback onTap;
  final Color backgroundColor;
  final Widget child;

  const _SocialButtonBase({
    required this.onTap,
    required this.backgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 56,
          width: double.infinity,
          child: child,
        ),
      ),
    );
  }
}

// ─── Footer ────────────────────────────────────────────────────────────────
class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: 13,
          color: Color(0xFF64748B),
        ),
        children: [
          const TextSpan(text: "Don't have an account? "),
          WidgetSpan(
            child: GestureDetector(
              onTap: () {},
              child: const Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}