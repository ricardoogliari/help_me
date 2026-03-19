import 'package:flutter/material.dart';

// ─── Constants ─────────────────────────────────────────────────────────────
const kPrimary = Color(0xFF2BEECD);
const kBgLight = Color(0xFFF6F8F8);
const kBgDark = Color(0xFF10221F);

// ─── App Root ──────────────────────────────────────────────────────────────
class LoginHome extends StatelessWidget {
  const LoginHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const LoginScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: isDark ? kBgDark : kBgLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: kPrimary,
        brightness: brightness,
      ),
      fontFamily: 'Roboto',
      useMaterial3: true,
    );
  }
}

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
                      _SocialButtons(),

                      const SizedBox(height: 24),

                      // Divider + email button
                      _EmailSection(isDark: isDark),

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
class _SocialButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _GoogleButton(),
        const SizedBox(height: 12),
        _AppleButton(),
        const SizedBox(height: 12),
        _FacebookButton(),
      ],
    );
  }
}

// Google
class _GoogleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return _SocialButtonBase(
      onTap: () {
        Navigator.pushReplacementNamed(context, '/history_list');
      },
      backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
      borderColor: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _GoogleLogo(),
          const SizedBox(width: 12),
          Text(
            'Continue with Google',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoogleLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paths = [
      (
      'M${size.width} ${size.height * 0.51}c0-${size.height * 0.033}-${size.width * 0.003}-${size.height * 0.065}-${size.width * 0.009}-${size.height * 0.094}H${size.width * 0.5}v${size.height * 0.178}h${size.width * 0.247}c-${size.width * 0.011} ${size.height * 0.057}-${size.width * 0.043} ${size.height * 0.106}-${size.width * 0.092} ${size.height * 0.138}v${size.height * 0.116}h${size.width * 0.149}c${size.width * 0.087}-${size.height * 0.08} ${size.width * 0.137}-${size.height * 0.198} ${size.width * 0.137}-${size.height * 0.338}z',
      const Color(0xFF4285F4)
      ),
      (
      'M${size.width * 0.5} ${size.height}c${size.width * 0.124} 0 ${size.width * 0.228}-${size.height * 0.041} ${size.width * 0.304}-${size.height * 0.111}l-${size.width * 0.149}-${size.height * 0.116}c-${size.width * 0.041} ${size.height * 0.028}-${size.width * 0.093} ${size.height * 0.044}-${size.width * 0.155} ${size.height * 0.044}-${size.width * 0.119} 0-${size.width * 0.220}-${size.height * 0.081}-${size.width * 0.257}-${size.height * 0.189}H${size.width * 0.091}v${size.height * 0.119}C${size.width * 0.166} ${size.height * 0.855} ${size.width * 0.321} ${size.height} ${size.width * 0.5} ${size.height}z',
      const Color(0xFF34A853)
      ),
      (
      'M${size.width * 0.243} ${size.height * 0.588}c-${size.width * 0.009}-${size.height * 0.028}-${size.width * 0.015}-${size.height * 0.057}-${size.width * 0.015}-${size.height * 0.088}s${size.width * 0.006}-${size.height * 0.060} ${size.width * 0.015}-${size.height * 0.088}V${size.height * 0.295}H${size.width * 0.091}C${size.width * 0.06} ${size.height * 0.356} ${size.width * 0.042} ${size.height * 0.426} ${size.width * 0.042} ${size.height * 0.5}s${size.width * 0.018} ${size.height * 0.144} ${size.width * 0.049} ${size.height * 0.205}l${size.width * 0.119}-${size.height * 0.093} ${size.width * 0.034}-${size.height * 0.026}z',
      const Color(0xFFFBBC05)
      ),
      (
      'M${size.width * 0.5} ${size.height * 0.224}c${size.width * 0.068} 0 ${size.width * 0.128} ${size.height * 0.023} ${size.width * 0.176} ${size.height * 0.068}l${size.width * 0.131}-${size.height * 0.131}C${size.width * 0.727} ${size.height * 0.087} ${size.width * 0.624} ${size.height * 0.042} ${size.width * 0.5} ${size.height * 0.042}c-${size.width * 0.179} 0-${size.width * 0.334} ${size.height * 0.098}-${size.width * 0.409} ${size.height * 0.253}l${size.width * 0.152} ${size.height * 0.119}c${size.width * 0.037}-${size.height * 0.108} ${size.width * 0.138}-${size.height * 0.189} ${size.width * 0.257}-${size.height * 0.189}z',
      const Color(0xFFEA4335)
      ),
    ];

    for (final (_, color) in paths) {
      final paint = Paint()..color = color;
      // Simplified: draw a placeholder circle with G colors
      //_ = paint; // suppress unused
    }

    // Draw simplified Google "G" logo using arcs
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 3;

    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      -1.05,
      4.2,
      false,
      paint,
    );

    paint.color = const Color(0xFF34A853);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      0.5,
      1.1,
      false,
      Paint()
        ..color = const Color(0xFF34A853)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}

// Apple
class _AppleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return _SocialButtonBase(
      onTap: () {
        Navigator.pushReplacementNamed(context, '/history_list');
      },
      backgroundColor: isDark ? Colors.white : const Color(0xFF0F172A),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.apple,
            color: isDark ? Colors.black : Colors.white,
            size: 22,
          ),
          const SizedBox(width: 12),
          Text(
            'Continue with Apple',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.black : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

// Facebook
class _FacebookButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SocialButtonBase(
      onTap: () {
        Navigator.pushReplacementNamed(context, '/history_list');
      },
      backgroundColor: const Color(0xFF1877F2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _FacebookLogo(),
          const SizedBox(width: 12),
          const Text(
            'Continue with Facebook',
            style: TextStyle(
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
  final Color? borderColor;
  final Widget child;

  const _SocialButtonBase({
    required this.onTap,
    required this.backgroundColor,
    required this.child,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 56,
          width: double.infinity,
          decoration: borderColor != null
              ? BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor!),
          )
              : null,
          child: child,
        ),
      ),
    );
  }
}

// ─── Email Section ─────────────────────────────────────────────────────────
class _EmailSection extends StatelessWidget {
  final bool isDark;
  const _EmailSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider with "or"
        Row(
          children: [
            Expanded(
              child: Divider(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE2E8F0),
                thickness: 1,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'or',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE2E8F0),
                thickness: 1,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Email button
        Material(
          color: kPrimary.withOpacity(isDark ? 0.2 : 0.1),
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: () {
              Navigator.pushReplacementNamed(context, '/history_list');
            },
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 56,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: kPrimary.withOpacity(isDark ? 0.3 : 0.2),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.mail_outline_rounded,
                    color: isDark ? kPrimary : const Color(0xFF1E293B),
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Use email address',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? kPrimary : const Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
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