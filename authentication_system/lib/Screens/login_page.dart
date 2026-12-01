import 'package:authentication_system/Dtos/login_dto.dart';
import 'package:authentication_system/Screens/home_page.dart';
import 'package:authentication_system/Screens/register_page.dart';
import 'package:authentication_system/Services/auth_service.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final key = GlobalKey<FormState>();
  final userController = TextEditingController();
  final passController = TextEditingController();
  bool isLoading = false;
  bool showPassword = false;
  void _login(LoginDto user) async {
    if (!key.currentState!.validate()) return;
    setState(() => isLoading = true);
    final success = await AuthSerivce.login(user);
    if (!mounted) return;
    setState(() => isLoading = false);
    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color.fromARGB(255, 255, 17, 0),
          content: Text("login failed"),
        ),
      );
    }
  }

  @override
  void dispose() {
    userController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: key,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(height: 100),
                  Icon(Icons.person, size: 200, color: Colors.grey),
                  Padding(
                    padding: const EdgeInsets.all(40),
                    child: TextFormField(
                      controller: userController,
                      decoration: InputDecoration(
                        hintText: "Enter your Username or Email ..",
                        hintStyle: TextStyle(fontSize: 20),
                        prefixIcon: Icon(Icons.email),
                        label: Text("Username or Email"),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Your username of email is required";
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
                    onPressed: isLoading
                        ? null
                        : () async {
                            _login(
                              LoginDto(
                                username: userController.text.trim(),
                                password: passController.text,
                              ),
                            );
                          },
                    child: isLoading
                        ? CircularProgressIndicator()
                        : Text("Login"),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterPage()),
                      );
                    },
                    child: Text("I don't have account , create new "),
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
