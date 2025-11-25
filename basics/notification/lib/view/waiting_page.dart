import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:notfication/service/notification_service.dart';

class WaitingPage extends StatefulWidget {
  final int totalSeconds;
  final String enteredCode;

  const WaitingPage({
    super.key,
    required this.totalSeconds,
    required this.enteredCode,
  });

  @override
  State<WaitingPage> createState() => _WaitingPageState();
}

class _WaitingPageState extends State<WaitingPage> {
  late int remainingSeconds;
  String? decryptedMessage;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    remainingSeconds = widget.totalSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });

        // Geri sayım ile birlikte ilerleme bildirimini güncelle
        await NotificationService.showProgressNotification(
          widget.totalSeconds - remainingSeconds, // Geçen süre
          widget.totalSeconds,
        );
      } else {
        // Geri sayım bitti
        timer.cancel();
        await NotificationService.cancelProgressNotification();
        _decryptMessage();
      }
    });
  }

  void _decryptMessage() async {
    // 15 saniyelik şifre çözme süresi tamamlandı.
    String finalResult;
    String finalTitle;

    if (widget.enteredCode == "1234") {
      finalTitle = "SUCCESS: MESSAGE DECRYPTED";
      // Görev Kuralı: Şifre çözülen mesaj string bir değişkende
      String decodedString = "SOS - Konum: 41.00, 28.00. Hızlı hareket edin!";
      finalResult = decodedString;
    } else {
      finalTitle = "ACCESS DENIED";
      finalResult =
          "Girilen Kod Hatalı. Şifre çözme tamamlandı ancak içeriğe ulaşılamıyor.";
    }

    //Sonuç bir notification olarak gönderilir.
    await NotificationService.showDecryptedNotification(
      title: finalTitle,
      body: finalResult,
    );

    // Mesaj aynı zamanda waiting view model'de (bu sayfada) Text içinde gösterilir.
    setState(() {
      decryptedMessage = finalResult;
    });

    // Görev Kuralı: Mesaj birkaç saniye (6 saniye) sonra kaybolur ve geri dönülür.
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    NotificationService.cancelProgressNotification();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isFinished = remainingSeconds <= 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(isFinished ? "DECRYPT COMPLETE" : "DECRYPTING..."),
        centerTitle: true,
        backgroundColor: isFinished ? Colors.green : Colors.amber,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Lottie animasyonu için
              if (!isFinished)
                Lottie.network(
                  'https://lottie.host/7e00994f-4a31-4081-8b01-f9259af2f01f/9w0iK9y6g5.json',
                  height: 150,
                  repeat: true,
                )
              else
                const Icon(Icons.check_circle, size: 100, color: Colors.green),

              const SizedBox(height: 30),

              Text(
                isFinished
                    ? "STATUS: Message ready for review."
                    : "TIME LEFT: $remainingSeconds seconds",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              if (decryptedMessage != null)
                Card(
                  color: Colors.grey[900],
                  margin: const EdgeInsets.only(top: 20),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "DECRYPTED MESSAGE (READ QUICKLY!):",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.redAccent,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          decryptedMessage!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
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
