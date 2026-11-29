import 'package:flutter/material.dart';

void main() {
  runApp(const BrewHavenApp());
}

class BrewHavenApp extends StatelessWidget {
  const BrewHavenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brew Haven',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF3E5D5),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4B3321)),
        useMaterial3: true,
      ),
      home: const BrewHavenSignInScreen(),
    );
  }
}

class BrewHavenSignInScreen extends StatelessWidget {
  const BrewHavenSignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Brew Haven',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4B3321),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 20.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Brew Haven',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B1B10),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Coffee cup logo badge
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7D2BA),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.coffee_rounded,
                      size: 64,
                      color: Color(0xFF4B3321),
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Sign In / Sign Up Tab Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(bottom: 4),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xFF2B1B10),
                              width: 2.5,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2B1B10),
                          ),
                        ),
                      ),
                      const Text(
                        'Sign up',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF5C4433),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // White Form Card Container
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Email Row
                        const Row(
                          children: [
                            Icon(
                              Icons.email_outlined,
                              size: 18,
                              color: Color(0xFF4B3321),
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Email Address:',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2B1B10),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 2,
                          width: double.infinity,
                          color: const Color(0xFF4B3321),
                        ),
                        const SizedBox(height: 22),
                        // Password Row
                        const Row(
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 18,
                              color: Color(0xFF4B3321),
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Password:',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2B1B10),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 2,
                          width: double.infinity,
                          color: const Color(0xFF4B3321),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Dark Brown Sign In Button Container
                  Container(
                    width: 190,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4B3321),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF4B3321),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}