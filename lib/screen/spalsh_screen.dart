import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transactionproject/screen/bottombar_screen.dart';
import 'package:transactionproject/screen/login_screen.dart';

class Spalshscreen extends StatefulWidget {
  const Spalshscreen({super.key});

  @override
  State<Spalshscreen> createState() => _SpalshscreenState();
}

class _SpalshscreenState extends State<Spalshscreen> {
  @override
  void initState() {
    super.initState();
    chechData();
  }

  Future<void> chechData() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    final isLoad = pref.getBool('isLoad') ?? false;
    await Future.delayed(const Duration(seconds: 3));

    if (isLoad) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottombarScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Loginscreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image(
          image: AssetImage('assets/image/unnamed (1).png'),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
