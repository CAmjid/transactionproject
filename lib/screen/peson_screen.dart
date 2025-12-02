import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transactionproject/models/transaction.dart';
import 'package:transactionproject/screen/login_screen.dart';
import 'package:transactionproject/widgets/apptext.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key});

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
  String username = 'User';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      username = pref.getString('username') ?? 'User';
    });
  }

  void logout() async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const AppText(
            name: "Logout",
            size: 15,
          ),
          content: const AppText(name: "Are you sure you want to log out?"),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
                onPressed: () async {
                  final box = Hive.box<Transaction>('transactions');
                  await box.clear();

                  final pref = await SharedPreferences.getInstance();
                  await pref.clear();

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Loginscreen()),
                  );
                },
                child: const AppText(
                  name: "Logout",
                  color: Colors.red,
                )),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.amber,
                  child: AppText(
                    name: username.isNotEmpty ? username[0].toUpperCase() : "U",
                    color: Colors.white,
                    size: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              AppText(
                name: username,
                size: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              const SizedBox(height: 30),
              Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 6,
                child: const ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.wallet,
                      size: 28,
                    ),
                  ),
                  title: AppText(
                    name: 'Account',
                    size: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  trailing: Icon(Icons.arrow_forward_ios,
                      size: 18, color: Colors.grey),
                ),
              ),
              Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 6,
                child: const ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 226, 151, 54),
                    child: Icon(
                      Icons.settings,
                      size: 28,
                    ),
                  ),
                  title: AppText(
                    name: 'Settings',
                    size: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  trailing: Icon(Icons.arrow_forward_ios,
                      size: 18, color: Colors.grey),
                ),
              ),
              Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 6,
                child: ListTile(
                  onTap: logout,
                  leading: const CircleAvatar(
                    backgroundColor: Colors.red,
                    child: Icon(Icons.logout),
                  ),
                  title: const AppText(
                    name: 'Logout',
                    size: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios,
                      size: 18, color: Colors.grey),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
