import 'package:flutter/material.dart';

void main() {
  runApp(const CivicSenseApp());
}

// ============================================================
// CIVICSENSE APP
// ============================================================

class CivicSenseApp extends StatelessWidget {
  const CivicSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CivicSense',

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),

      home: const SplashScreen(),
    );
  }
}

// ============================================================
// SPLASH SCREEN
// ============================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // ----------------------------------------------------------
    // ANIMATION
    // ----------------------------------------------------------

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _animationController.forward();

    // ----------------------------------------------------------
    // SPLASH DURATION
    // ----------------------------------------------------------

    Future.delayed(
      const Duration(seconds: 4),
      () {
        if (!mounted) return;

        // Later, navigate to your onboarding/login screen here.
        //
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => const LoginScreen(),
        //   ),
        // );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [

          // ====================================================
          // CITY BACKGROUND IMAGE
          // ====================================================

          Image.asset(
            'assets/images/splashscreenbackgroundjpeg.jpeg',
            fit: BoxFit.cover,
          ),

          // ====================================================
          // DARK OVERLAY
          // ====================================================

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,

                colors: [
                  Colors.black.withOpacity(0.15),
                  Colors.black.withOpacity(0.05),
                  Colors.black.withOpacity(0.25),
                  Colors.black.withOpacity(0.60),
                ],

                stops: const [
                  0.0,
                  0.35,
                  0.70,
                  1.0,
                ],
              ),
            ),
          ),

          // ====================================================
          // SUBTLE BLUE OVERLAY
          // ====================================================

          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.0, -0.15),
                radius: 0.9,

                colors: [
                  const Color(0xFF2196F3).withOpacity(0.10),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // ====================================================
          // MAIN CONTENT
          // ====================================================

          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,

              child: ScaleTransition(
                scale: _scaleAnimation,

                child: _buildSplashContent(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // SPLASH CONTENT
  // ==========================================================

  Widget _buildSplashContent() {
    return Column(
      children: [

        // ------------------------------------------------------
        // TOP SPACE
        // ------------------------------------------------------

        const Spacer(
          flex: 3,
        ),

        // ------------------------------------------------------
        // LOGO
        // ------------------------------------------------------

        _buildLogo(),

        const SizedBox(
          height: 22,
        ),

        // ------------------------------------------------------
        // CIVICSENSE TEXT
        // ------------------------------------------------------

        _buildAppName(),

        const SizedBox(
          height: 10,
        ),

        // ------------------------------------------------------
        // TAGLINE
        // ------------------------------------------------------

        _buildTagline(),

        // ------------------------------------------------------
        // MIDDLE SPACE
        // ------------------------------------------------------

        const Spacer(
          flex: 2,
        ),

        // ------------------------------------------------------
        // LOADING CIRCLE
        // ------------------------------------------------------

        _buildLoadingIndicator(),

        const SizedBox(
          height: 12,
        ),

        // ------------------------------------------------------
        // LOADING TEXT
        // ------------------------------------------------------

        const Text(
          'Loading...',

          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),

        // ------------------------------------------------------
        // BOTTOM SPACE
        // ------------------------------------------------------

        const Spacer(
          flex: 2,
        ),

        // ------------------------------------------------------
        // VERSION
        // ------------------------------------------------------

        const Text(
          'VERSION 1.0.0',

          style: TextStyle(
            color: Colors.white70,
            fontSize: 10,
            fontWeight: FontWeight.w500,
            letterSpacing: 2.0,
          ),
        ),

        const SizedBox(
          height: 24,
        ),
      ],
    );
  }

  // ==========================================================
  // LOGO
  // ==========================================================

  Widget _buildLogo() {
    return SizedBox(
      width: 150,
      height: 150,

      child: Image.asset(
        'assets/images/logo3.jpeg',

        fit: BoxFit.contain,
      ),
    );
  }

  // ==========================================================
  // APP NAME
  // ==========================================================

  Widget _buildAppName() {
    return RichText(
      textAlign: TextAlign.center,

      text: const TextSpan(
        children: [

          // CIVIC
          TextSpan(
            text: 'Civic',

            style: TextStyle(
              color: Colors.white,

              fontSize: 38,

              fontWeight: FontWeight.w700,

              letterSpacing: -1.2,
            ),
          ),

          // SENSE
          TextSpan(
            text: 'Sense',

            style: TextStyle(
              color: Color(0xFF2196F3),

              fontSize: 38,

              fontWeight: FontWeight.w700,

              letterSpacing: -1.2,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // TAGLINE
  // ==========================================================

  Widget _buildTagline() {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 30,
      ),

      child: Text(
        'Your City, Your Responsibility.',

        textAlign: TextAlign.center,

        style: TextStyle(
          color: Colors.white,

          fontSize: 14,

          fontWeight: FontWeight.w500,

          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // ==========================================================
  // LOADING INDICATOR
  // ==========================================================

  Widget _buildLoadingIndicator() {
    return const SizedBox(
      width: 42,
      height: 42,

      child: CircularProgressIndicator(
        strokeWidth: 3,

        valueColor: AlwaysStoppedAnimation<Color>(
          Color(0xFF64B5F6),
        ),

        backgroundColor: Colors.white24,
      ),
    );
  }
}