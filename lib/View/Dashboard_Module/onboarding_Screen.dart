// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'package:super_x/Model/onboarding_Screen.dart';
// import 'package:super_x/View/Landing_Module/Landing_page.dart';

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController _pageController = PageController();
//   int selectedIndex = 0;

//   List<OnboardingModel> onboardingPages = [
//     OnboardingModel(
//       title: "Report Civic Issues Easily",
//       description:
//           "No more ignoring the problems around you. With this app, you can report civic issues like potholes, garbage, broken streetlights, or water leakage in just a few steps.",
//       image:
//           "assets/Images/hand-drawn-flat-design-people-waving-illustration_23-2149216033-removebg-preview.png",
//     ),
//     OnboardingModel(
//       title: "Capture & Report",
//       description:
//           "Simply click a photo, add a short description, and upload the issue. Your report will directly reach the concerned authorities for faster action.",
//       image:
//           "assets/Images/protest-against-racism_23-2148580498-removebg-preview.png",
//     ),
//     OnboardingModel(
//       title: "Let's Get Started",
//       description:
//           "You're not alone! People in your community can support or upvote your reports, helping authorities understand the seriousness of an issue. Together, we can build a cleaner and better city.",
//       image: "assets/Images/sliderimage.png",
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xfff8f9fa), Color(0xffe6f0ff)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 Expanded(
//                   child: PageView.builder(
//                     controller: _pageController,
//                     itemCount: onboardingPages.length,
//                     onPageChanged: (index) {
//                       setState(() => selectedIndex = index);
//                     },
//                     itemBuilder: (context, index) {
//                       return Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const SizedBox(height: 80),
//                           Container(
//                             padding: const EdgeInsets.all(20),
//                             margin: const EdgeInsets.symmetric(horizontal: 25),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(30),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black12,
//                                   blurRadius: 12,
//                                   spreadRadius: 2,
//                                   offset: const Offset(0, 5),
//                                 ),
//                               ],
//                             ),
//                             height: 280,
//                             width: double.infinity,
//                             child: Image.asset(onboardingPages[index].image),
//                           ),
//                           const SizedBox(height: 40),
//                           Text(
//                             onboardingPages[index].title,
//                             style: GoogleFonts.poppins(
//                               fontSize: 24,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black87,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                           const SizedBox(height: 15),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 25),
//                             child: Text(
//                               onboardingPages[index].description,
//                               style: GoogleFonts.roboto(
//                                 fontSize: 14,
//                                 color: Colors.black54,
//                                 height: 1.5,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 30,
//                     horizontal: 25,
//                   ),
//                   child: Column(
//                     children: [
//                       SmoothPageIndicator(
//                         controller: _pageController,
//                         count: onboardingPages.length,
//                         effect: ExpandingDotsEffect(
//                           dotHeight: 10,
//                           dotWidth: 12,
//                           spacing: 8,
//                           radius: 20,
//                           activeDotColor: Colors.blue.shade700,
//                           dotColor: Colors.grey.shade300,
//                         ),
//                       ),
//                       const SizedBox(height: 25),
//                       ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.blue.shade700,
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 60,
//                             vertical: 15,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                           elevation: 5,
//                         ),
//                         onPressed: () {
//                           if (selectedIndex == onboardingPages.length - 1) {
//                             Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const LandingPage(),
//                               ),
//                             );
//                           } else {
//                             _pageController.nextPage(
//                               duration: const Duration(milliseconds: 500),
//                               curve: Curves.easeInOut,
//                             );
//                           }
//                         },
//                         child: Text(
//                           selectedIndex == onboardingPages.length - 1
//                               ? "Get Started"
//                               : "Next",
//                           style: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             if (selectedIndex != onboardingPages.length - 1)
//               Positioned(
//                 top: 50,
//                 right: 20,
//                 child: TextButton(
//                   onPressed: () {
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const LandingPage(),
//                       ),
//                     );
//                   },
//                   child: Text(
//                     "Skip",
//                     style: GoogleFonts.poppins(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.blue.shade700,
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:super_x/Model/onboarding_Screen.dart';
import 'package:super_x/View/Landing_Module/Landing_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int selectedIndex = 0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  List<OnboardingModel> onboardingPages = [
    OnboardingModel(
      title: "Report Civic Issues Easily",
      description:
          "No more ignoring the problems around you. Report civic issues like potholes, garbage, broken streetlights, or water leakage in just a few steps.",
      image:
          "assets/Images/hand-drawn-flat-design-people-waving-illustration_23-2149216033-removebg-preview.png",
    ),
    OnboardingModel(
      title: "Capture & Report",
      description:
          "Simply click a photo, add a short description, and upload the issue. Your report will directly reach the concerned authorities for faster action.",
      image:
          "assets/Images/protest-against-racism_23-2148580498-removebg-preview.png",
    ),
    OnboardingModel(
      title: "Let's Get Started",
      description:
          "You're not alone! People in your community can support or upvote your reports, helping authorities understand the seriousness of an issue.",
      image: "assets/Images/sliderimage.png",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );
    _animationController.forward();
  }

  void _nextPage() {
    if (selectedIndex < onboardingPages.length - 1) {
      _animationController.reset();
      _animationController.forward();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    } else {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LandingPage(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 1),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFA1C4FD), Color(0xFFC2E9FB), Color(0xFFFEE3E0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: onboardingPages.length,
                    onPageChanged: (index) {
                      setState(() => selectedIndex = index);
                      _animationController.reset();
                      _animationController.forward();
                    },
                    itemBuilder: (context, index) {
                      final page = onboardingPages[index];
                      return FadeTransition(
                        opacity: _fadeAnimation,
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(height: 80),
                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.white,
                                        Colors.blue.shade50,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.blue.withOpacity(0.15),
                                        blurRadius: 15,
                                        spreadRadius: 2,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  height: 280,
                                  width: double.infinity,
                                  child: Image.asset(page.image),
                                ),
                                const SizedBox(height: 40),
                                Text(
                                  page.title,
                                  style: GoogleFonts.poppins(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.blueGrey[900],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  page.description,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14.5,
                                    color: Colors.blueGrey[700],
                                    height: 1.6,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40, top: 20),
                  child: Column(
                    children: [
                      SmoothPageIndicator(
                        controller: _pageController,
                        count: onboardingPages.length,
                        effect: ExpandingDotsEffect(
                          dotHeight: 10,
                          dotWidth: 12,
                          spacing: 8,
                          radius: 20,
                          activeDotColor: Colors.blue.shade700,
                          dotColor: Colors.grey.shade300,
                        ),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(
                        onPressed: _nextPage,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 70,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          backgroundColor: Colors.blue.shade700,
                          shadowColor: Colors.blue.shade200,
                          elevation: 6,
                        ),
                        child: Text(
                          selectedIndex == onboardingPages.length - 1
                              ? "Get Started"
                              : "Next",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (selectedIndex != onboardingPages.length - 1)
              Positioned(
                top: 50,
                right: 20,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => const LandingPage(),
                        transitionsBuilder: (_, animation, __, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        transitionDuration: const Duration(milliseconds: 700),
                      ),
                    );
                  },
                  child: Text(
                    "Skip",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue.shade700,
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
