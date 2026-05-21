import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbitController;
  Timer? _forceTimeout;

  @override
  void initState() {
    super.initState();
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _forceTimeout = Timer(const Duration(seconds: 7), _navigateAway);
    _initializeApp();
  }

  void _navigateAway() {
    if (!mounted) return;
    final auth = context.read<AuthProvider>();
    if (auth.isLoggedIn) {
      context.go('/home');
    } else {
      context.go('/login');
    }
  }

  Future<void> _initializeApp() async {
    try {
      final auth = context.read<AuthProvider>();
      await Future.delayed(const Duration(milliseconds: 1500));

      await auth.tryAutoLogin().timeout(
        const Duration(seconds: 4),
        onTimeout: () => auth.setUnauthenticated(),
      );
    } catch (_) {
      if (!mounted) return;
      context.read<AuthProvider>().setUnauthenticated();
    }

    if (!mounted) return;
    _forceTimeout?.cancel();

    final auth = context.read<AuthProvider>();
    if (auth.isLoggedIn) {
      context.go('/home');
    } else {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _forceTimeout?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A237E), Color(0xFF2979FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            _buildCircuitPattern(),
            _buildBloomEffect(),
            _buildCenterContent(),
            _buildBottomLoading(),
            _buildParticles(),
          ],
        ),
      ),
    );
  }

  Widget _buildCircuitPattern() {
    return Positioned.fill(
      child: Opacity(
        opacity: 0.3,
        child: CustomPaint(
          painter: _CircuitPatternPainter(),
        ),
      ),
    );
  }

  Widget _buildBloomEffect() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      child: Center(
        child: Container(
          width: 500,
          height: 500,
          decoration: BoxDecoration(
            color: AppColors.softCyan.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildCenterContent() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.rocket_launch,
              size: 64,
              color: AppColors.primaryContainer,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'AppForge',
            style: AppTypography.headlineLgMobile.copyWith(
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your App, Our Craft.',
            style: AppTypography.bodyMd.copyWith(
              color: AppColors.softCyan.withValues(alpha: 0.9),
              fontStyle: FontStyle.italic,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomLoading() {
    return Positioned(
      bottom: 64,
      left: 0,
      right: 0,
      child: Column(
        children: [
          SizedBox(
            width: 32,
            height: 32,
            child: AnimatedBuilder(
              animation: _orbitController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _orbitController.value * 2 * pi,
                  child: child,
                );
              },
              child: const SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  color: AppColors.white,
                  strokeWidth: 2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'INITIALIZING ENVIRONMENT',
            style: AppTypography.labelSm.copyWith(
              color: AppColors.white.withValues(alpha: 0.5),
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticles() {
    return Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(
          painter: _ParticlePainter(15),
        ),
      ),
    );
  }
}

class _CircuitPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.1)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const spacing = 80.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 20, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ParticlePainter extends CustomPainter {
  final int count;

  _ParticlePainter(this.count);

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(42);
    final paint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1);

    for (int i = 0; i < count; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final r = random.nextDouble() * 4 + 2;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
