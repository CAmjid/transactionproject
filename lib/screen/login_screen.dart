import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transactionproject/screen/bottombar_screen.dart';
import 'package:transactionproject/widgets/apptext.dart';
import 'package:transactionproject/widgets/textfieldcustom.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final usercontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  bool isChecked = false;
  bool obscureText = true;

  Future<void> submit() async {
    final username = usercontroller.text;

    if (_formkey.currentState!.validate()) {
      final SharedPreferences pref = await SharedPreferences.getInstance();
      await pref.setBool('isLoad', true);
      await pref.setString('username', username);
      if (!mounted) return;
      if (isChecked) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: AppText(name: 'Welcome'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const BottombarScreen()),
        );                      
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: AppText(name: "Please accept Remember me."),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFEEEEEE),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            height: screenHeight * 0.68,
            width: screenWidth * 0.9,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AppText(
                    name: "Login",
                    size: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 20),
                  Textfieldcustom(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter username';
                      }
                      return null;
                    },
                    controller: usercontroller,
                    title: 'Username',
                    fillColor: Colors.white,
                    filled: true,
                  ),
                  const SizedBox(height: 12),
                  Textfieldcustom(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter password';
                      }
                      return null;
                    },
                    controller: passwordcontroller,
                    title: 'Password',
                    fillColor: Colors.white,
                    filled: true,
                    obscuretext: obscureText,
                    sufixicon: Icon(
                      obscureText ? Icons.visibility : Icons.visibility_off,
                      
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            side: const BorderSide(color: Colors.grey),
                            activeColor: Colors.blue,
                            value: isChecked,
                            onChanged: (value) {
                              setState(() {
                                isChecked = value ?? false;
                              });
                            },
                          ),
                          const AppText(
                            name: 'Remember me',
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      const AppText(
                        name: 'Forgot password?',
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: submit,
                      child: const AppText(
                        name: 'Submit',
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Expanded(child: Divider(thickness: 1)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: AppText(
                          name: 'or',
                          color: Colors.grey,
                        ),
                      ),
                      Expanded(child: Divider(thickness: 1)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const AppText(
                    name: 'Sign In',
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                    size: 16,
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
