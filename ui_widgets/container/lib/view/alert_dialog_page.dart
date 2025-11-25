import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class AlertDialogPage extends StatelessWidget {
  const AlertDialogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      //  cupertino_icons: ^1.0.8
      // share_plus: ^10.0.0   gerekli kütühaneler
      appBar: AppBar(centerTitle: true, title: const Text("Alert Dialogs")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              showNoButtonAlert(context),
              const SizedBox(height: 16),
              showOneButtonAlert(context),
              const SizedBox(height: 16),
              showTwoButtonAlert(context),
              const SizedBox(height: 16),
              showTextFieldAlert(context),
              const SizedBox(height: 16),
              showActionSheet(context),
              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: () => showActivityController(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Activity Controller",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ElevatedButton showNoButtonAlert(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => const AlertDialog(
            title: Text('Butonsuz Uyarı'),
            content: Text('Bu bir butonsuz alert örneğidir.'),
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),

      child: const Text("Buton 0", style: TextStyle(color: Colors.white)),
    );
  }

  ElevatedButton showOneButtonAlert(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Tek Butonlu Uyarı"),
            content: const Text("Bu alert bir adet buton içerir."),
            actions: [
              TextButton(
                onPressed: () {
                  print("Tamam butonuna tıklandı");
                  Navigator.pop(context);
                },
                child: const Text("Tamam"),
              ),
            ],
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
      child: const Text(
        "1 Buton'lu alert",
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  ElevatedButton showTwoButtonAlert(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("İki Butonlu Uyarı"),
            content: Text("Bu Alert iki Adet Buton İçerir"),
            actions: [
              TextButton(
                onPressed: () {
                  print('Evet butonuna tıklandı');
                  Navigator.pop(context);
                },
                child: Text("Evet"),
              ),
              TextButton(
                onPressed: () {
                  print('Hayır butonuna tıklandı');
                  Navigator.pop(context);
                },
                child: const Text('Hayır'),
              ),
            ],
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
      child: Text("İki butonlu Alert", style: TextStyle(color: Colors.white)),
    );
  }

  ElevatedButton showTextFieldAlert(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Metin Girişi Uyarısı"),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: "bir metin giriniz"),
            ),

            actions: [
              TextButton(
                onPressed: () {
                  print('Girilen metin: ${controller.text}');
                  Navigator.pop(context);
                },
                child: const Text('Gönder'),
              ),
            ],
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.lightBlueAccent),

      child: Text(
        "Textfield ve butonlu",
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  ElevatedButton showActionSheet(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          builder: (_) => Container(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              children: [
                const ListTile(
                  title: Text("İşlem Seçiniz"),
                  subtitle: Text("Aşağıdaki seçeneklerden birini seçin"),
                ),
                ListTile(
                  leading: const Icon(Icons.share),
                  title: const Text("Paylaş"),
                  onTap: () {
                    print("Paylaş seçildi");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete),
                  title: const Text("Sil"),
                  onTap: () {
                    print("Sil seçildi");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.close),
                  title: const Text("Kapat"),
                  onTap: () {
                    print("Kapat seçildi");
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
      child: const Text("Action Sheet", style: TextStyle(color: Colors.white)),
    );
  }

  Future<void> showActivityController(BuildContext context) {
    return Share.share('Flutter alert görevimi tamamladım').then((_) {
      print('Paylaşım menüsü açıldı');
    });
  }
}
