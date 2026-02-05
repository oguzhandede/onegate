import 'package:flutter/material.dart';
import '../../core/constants/route_constants.dart';
import '../../core/storage/storage_service.dart';
import '../../core/utils/default_apps.dart';
import '../../data/datasources/local_datasource.dart';

/// Splash Page - Initial loading screen
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();

    // Navigate after delay
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    final storageService = StorageService();
    final isFirstLaunch = storageService.isFirstLaunch;

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Navigate to onboarding if first launch, otherwise go to home
    if (isFirstLaunch) {
      Navigator.pushReplacementNamed(context, RouteConstants.onboarding);
    } else {
      Navigator.pushReplacementNamed(context, RouteConstants.home);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
        isDark ? const Color(0xFF191121) : const Color(0xFFF7F6F8);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: child,
              ),
            );
          },
          child: SizedBox(
            width: 128,
            height: 128,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer gradient ring
                Container(
                  width: 128,
                  height: 128,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF7C3AED), // Violet-500
                        Color(0xFFEC4899), // Pink-500
                      ],
                    ),
                  ),
                ),
                // Inner hole (creates the 'O' shape)
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: backgroundColor,
                  ),
                ),
                // Abstract 'O' arc overlay
                SizedBox(
                  width: 64,
                  height: 64,
                  child: CustomPaint(
                    painter: _OneGateLogoPainter(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Custom painter for the OneGate logo arc
class _OneGateLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF7C3AED), // Violet-500
          Color(0xFFEC4899), // Pink-500
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();

    // Create the arc path (partial ring)
    // Outer circle
    path.addOval(Rect.fromLTWH(0, 0, size.width, size.height));

    // Inner circle (hole)
    final innerSize = size.width * 0.4;
    final innerOffset = (size.width - innerSize) / 2;
    path.addOval(Rect.fromLTWH(innerOffset, innerOffset, innerSize, innerSize));

    // Fill rule to create the ring
    path.fillType = PathFillType.evenOdd;

    // Clip to create arc effect (show only 3/4 of the ring)
    final clipPath = Path();
    clipPath.moveTo(size.width / 2, size.height / 2);
    clipPath.lineTo(size.width, size.height / 2);
    clipPath.lineTo(size.width, size.height);
    clipPath.lineTo(0, size.height);
    clipPath.lineTo(0, 0);
    clipPath.lineTo(size.width / 2, 0);
    clipPath.close();

    canvas.clipPath(clipPath);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
