import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "Bienvenido",
          body: "Descubre funciones increíbles de la app.",
          decoration: const PageDecoration(
            bodyAlignment: Alignment.center,
            imageAlignment: Alignment.center,
            pageColor: Color(0xFFF8FAFC),
          ),
          // image: Center(
          //   child: Image.asset('assets/onboarding1.png', width: 250),
          // ),
        ),
        PageViewModel(
          title: "Organiza tu día",
          body: "Mantén tus tareas y recordatorios al día.",
          decoration: const PageDecoration(
            bodyAlignment: Alignment.center,
            imageAlignment: Alignment.center,
            pageColor: Color(0xFFF8FAFC),
          ),
          // image: Center(
          //   child: Image.asset('assets/onboarding2.png', width: 250),
          // ),
        ),
        PageViewModel(
          title: "Comencemos",
          body: "Configura tu perfil y empieza ahora.",
          decoration: const PageDecoration(
            bodyAlignment: Alignment.center,
            imageAlignment: Alignment.center,
            pageColor: Color(0xFFF8FAFC),
          ),
          // image: Center(
          //   child: Image.asset('assets/onboarding3.png', width: 250),
          // ),
        ),
      ],
      showSkipButton: true,
      skip: const Text("Saltar", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
      next: const Icon(LucideIcons.arrow_right, size: 24, color: Colors.black),
      done: const Text("Hecho", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
      onDone: () {
        Navigator.pushReplacementNamed(context, '/home');
      },
      onSkip: () {
        Navigator.pushReplacementNamed(context, '/home');
      },
    );
  }
}
