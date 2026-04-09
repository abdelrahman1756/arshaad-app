import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

import 'widgets/intro_header_section.dart';
import 'widgets/intro_actions_section.dart';
import 'widgets/stats_section.dart';
import 'widgets/features_section.dart';
import 'widgets/cta_section.dart';
import 'widgets/custom_animated_button.dart';
import 'data/intro_data.dart';
import 'package:shared_preferences/shared_preferences.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020B1D),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Stack(
              children: [
                // Top glow
                Positioned(
                  top: -10,
                  left: 30,
                  right: 30,
                  child: IgnorePointer(
                    child: Container(
                      height: 220,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(220),
                        gradient: const RadialGradient(
                          colors: [
                            Color(0x2238BDF8),
                            Color(0x163B82F6),
                            Colors.transparent,
                          ],
                          stops: [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                // Middle right glow
                Positioned(
                  top: 360,
                  right: -20,
                  child: IgnorePointer(
                    child: Container(
                      width: 170,
                      height: 170,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Color(0x335B3DF5),
                            Color(0x144C1D95),
                            Colors.transparent,
                          ],
                          stops: [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                // Bottom left glow
                Positioned(
                  bottom: 120,
                  left: -10,
                  child: IgnorePointer(
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Color(0x2238BDF8),
                            Color(0x1138BDF8),
                            Colors.transparent,
                          ],
                          stops: [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const IntroHeaderSection(),

                      IntroActionsSection(
                        primaryButton: CustomAnimatedButton(
                          text: "Get Started Free",
                         onTap: () async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('has_seen_intro', true);

  if (!context.mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const LoginScreen(),
    ),
  );
},
                          height: 48,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          borderRadius: 12,
                          gradientColors: const [
                            Color(0xFF5B7CFF),
                            Color(0xFF32D4FF),
                          ],
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x4432D4FF),
                              blurRadius: 22,
                              spreadRadius: 1,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        secondaryButton: CustomAnimatedButton(
                          text: "Watch Demo",
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Demo coming soon')),
                            );
                          },
                          height: 44,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          borderRadius: 12,
                          backgroundColor: const Color(0xFF11192C),
                          borderColor: const Color(0xFF2A334A),
                        ),
                      ),

                      StatsSection(stats: introStats),

                      FeaturesSection(features: introFeatures),

                      const SizedBox(height: 26),

                      CtaSection(
                        button: CustomAnimatedButton(
                          text: "Start Your Journey Today",
                         onTap: () async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('has_seen_intro', true);

  if (!context.mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const LoginScreen(),
    ),
  );
},
                          borderRadius: 12,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                          gradientColors: const [
                            Color(0xFF5B7CFF),
                            Color(0xFF32D4FF),
                          ],
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x3332D4FF),
                              blurRadius: 18,
                              spreadRadius: 1,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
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
