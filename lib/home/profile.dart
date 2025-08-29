import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart'; // 👈 adjust path if needed

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final AuthService _authService = AuthService();

  bool isLogin = true;
  bool _obscurePassword = true;
  bool _loading = false;
  String error = "";

  final _formKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  User? _user;

  @override
  void initState() {
    super.initState();
    _user = _authService.currentUser; // check Firebase session
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFA77693),
            Color(0xFF174871),
          ],
        ),
      ),
      child: Center(
        child: _user != null ? _buildUserProfile() : _buildAuthForm(),
      ),
    );
  }

  //
  // ✅ Profile UI after login
  //
  Widget _buildUserProfile() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircleAvatar(
          radius: 40,
          backgroundColor: Colors.white24,
          child: Icon(Icons.person, size: 40, color: Colors.white),
        ),
        const SizedBox(height: 10),
        Text(
          _user?.displayName ?? "Anonymous User",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          _user?.email ?? "No email",
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            shape: const StadiumBorder(),
          ),
          onPressed: () async {
            await _authService.signOut();
            setState(() => _user = null);
          },
          child: const Text("Logout"),
        ),
      ],
    );
  }

  //
  // ✅ Login / Signup Form
  //
  Widget _buildAuthForm() {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  isLogin ? "Sign In" : "Create Account",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                // Username (signup only)
                if (!isLogin)
                  TextFormField(
                    controller: usernameController,
                    decoration: _inputDecoration("Username"),
                    validator: (value) {
                      if (!isLogin && (value == null || value.isEmpty)) {
                        return "Please enter username";
                      }
                      return null;
                    },
                  ),
                if (!isLogin) const SizedBox(height: 16),

                // Email
                TextFormField(
                  controller: emailController,
                  decoration: _inputDecoration("Email"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    } else if (!value.contains("@") || !value.contains(".")) {
                      return "Invalid email";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: _obscurePassword,
                  decoration: _inputDecoration("Password").copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.white70,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter password";
                    } else if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Confirm Password (signup only)
                if (!isLogin)
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: true,
                    decoration: _inputDecoration("Confirm Password"),
                    validator: (value) {
                      if (!isLogin && value != passwordController.text) {
                        return "Passwords do not match";
                      }
                      return null;
                    },
                  ),
                if (!isLogin) const SizedBox(height: 20),

                // Submit Button
                ElevatedButton(
                  onPressed: _loading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(double.infinity, 48),
                    shape: const StadiumBorder(),
                  ),
                  child: _loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        )
                      : Text(isLogin ? "Sign In" : "Sign Up"),
                ),
                const SizedBox(height: 16),

                // Toggle login/signup
                TextButton(
                  onPressed: () {
                    setState(() {
                      isLogin = !isLogin;
                      error = "";
                    });
                  },
                  child: Text(
                    isLogin
                        ? "Don't have an account? Sign Up"
                        : "Already have an account? Login",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),

                if (error.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(error, style: const TextStyle(color: Colors.red)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //
  // ✅ Firebase Auth submit logic
  //
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      error = "";
      _loading = true;
    });

    try {
      User? user;
      if (isLogin) {
        user = await _authService.signIn(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      } else {
        user = await _authService.signUp(
          username: usernameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      }
      setState(() => _user = user);
    } catch (e) {
      setState(() => error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  //
  // ✅ Reusable input decoration
  //
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: Colors.white24,
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(50)),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    );
  }
}
