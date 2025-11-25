import 'package:flutter/material.dart';
import 'package:libraries/adapty_view/main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InAppScreenpage extends StatefulWidget {
  const InAppScreenpage({super.key});

  @override
  State<InAppScreenpage> createState() => _InAppScreenpageState();
}

class _InAppScreenpageState extends State<InAppScreenpage> {
  bool isPremium = false;

  @override
  void initState() {
    super.initState();
    checkPremiumStatus();
  }

  //üyelik doğrulama
  Future<void> checkPremiumStatus() async {
    final prefs = await SharedPreferences.getInstance();
    bool? premium = prefs.getBool('isPremium') ?? false;

    if (premium) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    }
  }

  Future<void> buyPremium() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isPremium', true);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Payment Completed")));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MainScreen()),
    );
  }

  Future<void> restorePurchase() async {
    final prefs = await SharedPreferences.getInstance();
    bool? premium = prefs.getBool('isPremium') ?? false;

    if (premium) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Purchase Restored")));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("No previous purchase found")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('In-App Purchases Screen'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            color: Colors.amber,
            margin: EdgeInsets.all(10),
            elevation: 2,
            child: Container(
              height: 250,
              width: double.infinity,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Per Month Price 19.99 USD",
                    style: TextStyle(fontSize: 17),
                  ),
                  ElevatedButton(
                    onPressed: buyPremium,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      "Buy",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: restorePurchase,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      "Restore Purchase",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
