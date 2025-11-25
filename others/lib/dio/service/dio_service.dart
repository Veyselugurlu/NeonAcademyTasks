import 'package:dio/dio.dart';
import 'package:others/dio/model/singer.dart';

const String API_URL = 'https://randomuser.me/api/?results=5';

class DioService {
  final Dio _dio;

  DioService()
    : _dio = Dio(
        BaseOptions(
          baseUrl: API_URL.substring(0, API_URL.indexOf('?')),
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 3),
        ),
      ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Authorization'] = 'Bearer MUSIC_TOKEN_12345';
          options.headers['Custom-App-Version'] = 'MelodyMaker-1.0';
          print('Dio Log: Gönderilen İstek URL: ${options.uri}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          print('Dio Log: Yanıt Kodu: ${response.statusCode}');
          handler.next(response);
        },
        onError: (DioException e, handler) {
          print('Dio Hata: ${e.message}');
          if (e.type == DioExceptionType.connectionTimeout) {
            print(
              'Dio Hata: Bağlantı Zaman Aşımı! Lütfen internet bağlantınızı kontrol edin.',
            );
          }
          handler.next(e);
        },
      ),
    );
  }

  Future<List<Singer>> fetchSingers() async {
    try {
      final response = await _dio.get('?results=5');

      if (response.statusCode == 200) {
        final List<dynamic> results = response.data['results'];

        List<Singer> singers =
            results
                .map((json) => Singer.fromJson(json as Map<String, dynamic>))
                .toList();

        return singers;
      } else {
        throw Exception('Sunucudan veri alınamadı: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Ağ hatası oluştu: ${e.message}');
    } catch (e) {
      throw Exception('Beklenmedik bir hata oluştu: $e');
    }
  }
}
