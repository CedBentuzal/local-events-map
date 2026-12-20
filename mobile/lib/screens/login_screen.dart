import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1230),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Color(0xFF111836),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFFEAF2FF),
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 8,
                        children: const [
                          Icon(
                            Icons.location_on,
                            color: Color(0xFF7FDBE6),
                            size: 32,
                          ),
                          Text(
                            'Beacon',
                            style: TextStyle(
                              color: Color(0xFFEAF2FF),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Welcome back',
                        style: TextStyle(
                          color: Color(0xFFEAF2FF),
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Log in to see what's happening around you tonight.",
                        style: TextStyle(
                          color: Color(0xFFA9B8D6),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Email',
                        style: TextStyle(
                          color: Color(0xFFA9B8D6),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(
                          color: Color(0xFFEAF2FF),
                          fontSize: 15,
                        ),
                        decoration: InputDecoration(
                          hintText: 'user@gmail.com',
                          hintStyle: const TextStyle(color: Color(0xFF6F7FA3)),
                          prefixIcon: const Icon(
                            Icons.email_outlined,
                            color: Color(0xFFA9B8D6),
                            size: 20,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF111836),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 17,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFF22305A),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFF7FDBE6),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Password',
                        style: TextStyle(
                          color: Color(0xFFA9B8D6),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        obscureText: _obscure,
                        style: const TextStyle(
                          color: Color(0xFFEAF2FF),
                          fontSize: 15,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Your password',
                          hintStyle: const TextStyle(color: Color(0xFF6F7FA3)),
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Color(0xFFA9B8D6),
                            size: 20,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscure = !_obscure;
                              });
                            },
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: const Color(0xFFA9B8D6),
                              size: 20,
                            ),
                          ),
                          filled: true,
                          fillColor: const Color(0xFF111836),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 17,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFF22305A),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFF7FDBE6),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Forgot password?',
                            style: TextStyle(
                              color: Color(0xFF7FDBE6),
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2F6FDB),
                            foregroundColor: Colors.white,
                            shape: const StadiumBorder(),
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          child: const Text('Log in'),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Row(
                        spacing: 12,
                        children: [
                          Expanded(child: Divider(color: Color(0xFF22305A))),
                          Text(
                            'or continue with',
                            style: TextStyle(
                              color: Color(0xFF6F7FA3),
                              fontSize: 13,
                            ),
                          ),
                          Expanded(child: Divider(color: Color(0xFF22305A))),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        spacing: 12,
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                backgroundColor: const Color(0xFF111836),
                                foregroundColor: const Color(0xFFEAF2FF),
                                side: const BorderSide(
                                  color: Color(0xFF22305A),
                                ),
                                shape: const StadiumBorder(),
                                minimumSize: const Size.fromHeight(54),
                                textStyle: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              child: const Text('Google'),
                            ),
                          ),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                backgroundColor: const Color(0xFF111836),
                                foregroundColor: const Color(0xFFEAF2FF),
                                side: const BorderSide(
                                  color: Color(0xFF22305A),
                                ),
                                shape: const StadiumBorder(),
                                minimumSize: const Size.fromHeight(54),
                                textStyle: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              child: const Text('Facebook'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'New to Beacon?',
                            style: TextStyle(
                              color: Color(0xFFA9B8D6),
                              fontSize: 15,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Create account',
                              style: TextStyle(
                                color: Color(0xFF7FDBE6),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ], // children
                  ), // Column
                ), // IntrinsicHeight
              ), // ConstrainedBox
            ); // return SingleChildScrollView
          }, // builder function
        ), // LayoutBuilder
      ), // SafeArea
    ); // Scaffold
  } // build method
}
