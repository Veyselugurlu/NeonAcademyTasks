import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:others/apis/view/api_screen.dart';
import 'package:others/dio/view/dio_page.dart';
import 'package:others/hive/model/hive.dart';
import 'package:others/hive/view/task_screen.dart';
import 'package:others/http_request/view/home_page.dart';
import 'package:others/object_box/data/object_box_state.dart';
import 'package:others/object_box/data/repositories/fragment_repo.dart';
import 'package:others/object_box/view/fragment_screen.dart';
import 'package:others/sqflite/view/form_screen.dart';
import 'package:others/sqflite/viewmodel/asgardian_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:others/hive/model/hive.dart';
import 'package:provider/provider.dart'; // Task ve TaskAdapter bu dosya ile ilişkilidir

//hive için // late Box<Task> taskBox; // Task'ları tutacak kutu (Box)

late ObjectBoxStore objectBoxStore;
late FragmentRepository fragmentRepository;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // //hive
  // final appDocumentDir = await getApplicationDocumentsDirectory();
  // // 2. Hive'ı başlat (Flutter için gerekli)
  // await Hive.initFlutter(appDocumentDir.path);
  // // 3. Oluşturulan TypeAdapter'ı kaydet
  // Hive.registerAdapter(TaskAdapter()); // 'task.g.dart' dosyasındaki adaptör

  // // 4. Kutuyu aç. Tüm Task nesneleri bu "tasks" kutusunda saklanacak.
  // taskBox = await Hive.openBox<Task>('tasks');
  try {
    // 1. Store'u başlat
    final ObjectBoxStore objectBox = await ObjectBoxStore.create();

    // 2. Repository'yi oluştur
    final FragmentRepository repository = FragmentRepository(objectBox);

    // 3. Uygulamayı başlat ve Repository'yi Provider ile ağaca ver
    runApp(
      Provider<FragmentRepository>.value(
        value: repository,
        child: const MyApp(),
      ),
    );
  } catch (e) {
    debugPrint("ObjectBox başlatılırken kritik hata oluştu: $e");
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text("Veritabanı Başlatma Hatası: Logları kontrol edin."),
          ),
        ),
      ),
    );
  }
  // runApp(
  //   BlocProvider(create: (context) => AsgardianCubit(), child: const MyApp()),
  // );
}

/*
 * RESTful API Nedir?
 * REST (Representational State Transfer), web servisleri oluşturmak için kullanılan bir mimari tarzdır.
 * RESTful API'ler, H TTP metotlarını (GET, POST, PUT, DELETE vb.) kullanarak kaynaklara (resource) erişim sağlar.
 * Veri genellikle JSON veya XML formatında gönderilir.
 *
 * API İçin Gerekenler:
 *  Endpoint (URL) Erişilecek kaynağın adresi (Örn: https://.../posts/1).
 *  HTTP İsteği (Method) Hangi işlemin yapılacağı (Örn: Veri okumak için GET).
 *  HTTP İstemcisi İsteği gönderecek bir araç/kütüphane (Flutter'da 'http' paketi).
 *  Model/Sınıf (Opsiyonel ama Önerilen) Gelen JSON verisini Dart nesnesine dönüştürmek.
 *  Yetkilendirme (Gerekirse) API anahtarı veya token gibi güvenlik bilgileri.
 */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FragmentListScreen(),
    );
  }
}
