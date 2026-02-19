import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/user.dart';
import '../logic/auth_notifier.dart';
import '../../../../core/theme/clay_theme.dart'; // Import Clay Theme

import '../logic/auth_notifier.dart';
import '../logic/auth_dependency_injection.dart'; // Import DI (keep if needed for other things, but authStateProvider handles it)

// Local provider removed. Using authStateProvider from auth_notifier.dart


class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  UserRole _selectedRole = UserRole.student;
  bool _isLogin = true; // Toggle between Login and Sign Up

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      if (_isLogin) {
        await ref.read(authStateProvider.notifier).login(email, password);
      } else {
        await ref.read(authStateProvider.notifier).signUp(email, password, _selectedRole);
      }
      
      if (mounted) {
         final state = ref.read(authStateProvider);
         final user = state.user;
         if (user != null) {
            _navigateBasedOnRole(user.role);
         } else if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
         }
      }
    }
  }
  
  void _navigateBasedOnRole(UserRole role) {
    if (role == UserRole.student) {
      context.go('/student');
    } else if (role == UserRole.driver) {
      context.go('/driver/dashboard');
    } else if (role == UserRole.vendor) {
      context.go('/vendor/dashboard');
    } else {
      context.go('/student'); // Default fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    // Listen for errors
    ref.listen(authStateProvider, (previous, next) {
      if (next.error != null && !next.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.error!)));
      }
      final user = next.user;
      if (user != null) {
        _navigateBasedOnRole(user.role);
      }
    });

    return Scaffold(
      backgroundColor: AppClayTheme.baseColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               const Icon(Icons.school, size: 80, color: AppClayTheme.primaryColor),
               const SizedBox(height: 20),
               Text(
                'Smart Campus',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppClayTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 40),
              
              ClayCard(
                borderRadius: 20,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          _isLogin ? 'Welcome Back' : 'Create Account',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 30),
                        
                        // Email Field (Embossed look for input)
                        ClayCard(
                          borderRadius: 30,
                          depth: -20, // Negative depth for inner shadow
                          spread: 1,
                          child: TextFormField(
                            controller: _emailController,
                            decoration: const InputDecoration(
                              hintText: 'Email',
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                            validator: (value) => value == null || value.isEmpty ? 'Please enter email' : null,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Password Field
                        ClayCard(
                          borderRadius: 30,
                          depth: -20,
                          spread: 1,
                          child: TextFormField(
                            controller: _passwordController,
                            decoration: const InputDecoration(
                              hintText: 'Password',
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                              prefixIcon: Icon(Icons.lock_outline),
                            ),
                            obscureText: true,
                            validator: (value) => value == null || value.length < 6 ? 'Min 6 chars' : null,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        if (!_isLogin)
                          ClayCard(
                            borderRadius: 30,
                            depth: -20,
                            spread: 1,
                            child: DropdownButtonFormField<UserRole>(
                              value: _selectedRole,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                prefixIcon: Icon(Icons.person_outline),
                                labelText: 'Select Role'
                              ),
                              items: [
                                UserRole.student,
                                UserRole.driver,
                                UserRole.vendor,
                              ]
                                  .map((role) => DropdownMenuItem(
                                        value: role,
                                        child: Text(role.name.toUpperCase()),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) setState(() => _selectedRole = value);
                              },
                            ),
                          ),
                        const SizedBox(height: 40),
                        
                        if (authState.isLoading)
                          const Center(child: CircularProgressIndicator())
                        else
                          ClayButton(
                            text: _isLogin ? 'LOGIN' : 'SIGN UP',
                            color: AppClayTheme.primaryColor,
                            onPressed: _submit,
                          ),
                          
                        const SizedBox(height: 20),
                        TextButton(
                          onPressed: () => setState(() => _isLogin = !_isLogin),
                          child: Text(_isLogin ? 'Create an account' : 'Already have an account? Login'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
