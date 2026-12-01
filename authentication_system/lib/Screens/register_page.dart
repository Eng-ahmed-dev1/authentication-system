import 'package:authentication_system/Dtos/register_dto.dart';
import 'package:authentication_system/Services/auth_service.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final userController = TextEditingController();
  final passController = TextEditingController();
  final emailController = TextEditingController();
  final fullnameController = TextEditingController();
  bool showPassword = false;
  bool isLoading = false;
  final key = GlobalKey<FormState>();
  void _register(RegisterDto user) async {
    if (!key.currentState!.validate()) return;
    setState(() => isLoading = true);
    final success = await AuthSerivce.register(user);
    if (!mounted) return;
    setState(() => isLoading = false);
    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color.fromARGB(255, 255, 17, 0),
          content: Text("Registeration failed"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Form(
          key: key,
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 100),
                Icon(Icons.person, size: 200, color: Colors.grey),
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: TextFormField(
                    controller: userController,
                    decoration: InputDecoration(
                      hintText: "Enter your username..",
                      hintStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.person),
                      label: Text("Username"),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Your username is required";
                      }
                      return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter your email..",
                      hintStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.email),
                      label: Text("Email"),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Your email is required";
                      }
                      return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: TextFormField(
                    controller: fullnameController,
                    decoration: InputDecoration(
                      hintText: "Enter your fullname..",
                      hintStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.badge_outlined),
                      label: Text("Full Name"),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Your full name is required";
                      }
                      return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: TextFormField(
                    obscureText: !showPassword,
                    controller: passController,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                        icon: !showPassword
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                      hintText: "Enter your Password ..",
                      hintStyle: TextStyle(fontSize: 20),
                      prefixIcon: Icon(Icons.lock),
                      label: Text("Password"),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Your password is required";
                      }
                      return null;
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    _register(
                      RegisterDto(
                        username: userController.text.trim(),
                        fullName: fullnameController.text.trim(),
                        email: emailController.text.trim(),
                        password: passController.text,
                      ),
                    );
                  },
                  child: Text("Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
