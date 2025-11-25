import 'package:flutter/material.dart';

class FinSmartPage extends StatelessWidget {
  const FinSmartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: const Text(
          'Fin Smart Flexibility',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [_messageAndLogo(), SizedBox(), _flexibleWidget()],
      ),
    );
  }

  Row _flexibleWidget() {
    return Row(
      children: [
        Flexible(
          flex: 2,
          child: Container(
            height: 150,
            color: Colors.blueAccent,
            child: Center(child: Text("Hesap Özeti")),
          ),
        ),
        SizedBox(height: 20),
        Flexible(
          flex: 3,
          child: Container(
            height: 150,
            color: Colors.greenAccent,
            child: Center(child: Text("Yatırım Durumu")),
          ),
        ),
      ],
    );
  }

  Row _messageAndLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Hoşgeldiniz!", style: TextStyle(color: Colors.white)),
        SizedBox(width: 20),
        Icon(Icons.account_balance_wallet, size: 50, color: Colors.green),
        SizedBox(height: 20),
      ],
    );
  }
}
