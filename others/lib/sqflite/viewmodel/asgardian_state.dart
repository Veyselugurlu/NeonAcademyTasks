import 'package:bloc/bloc.dart';
import 'package:others/sqflite/model/asgardian.dart';
import '../services/db_helper.dart';

abstract class AsgardianState {}

class AsgardianInitial extends AsgardianState {}

class AsgardianLoading extends AsgardianState {}

class AsgardianSuccess extends AsgardianState {
  final String message;
  AsgardianSuccess(this.message);
}

class AsgardianFailure extends AsgardianState {
  final String error;
  AsgardianFailure(this.error);
}

class AsgardianCubit extends Cubit<AsgardianState> {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  AsgardianCubit() : super(AsgardianInitial());

  Future<void> saveAsgardian({
    required String name,
    required String surname,
    required int age,
    required String email,
  }) async {
    emit(AsgardianLoading());

    try {
      final newAsgardian = Asgardian(
        name: name,
        surname: surname,
        age: age,
        email: email,
      );

      final result = await _dbHelper.insertAsgardian(newAsgardian);

      if (result > 0) {
        emit(
          AsgardianSuccess(
            "Thor'un verisi başarıyla kaydedildi! (ID: $result)",
          ),
        );
      } else {
        emit(AsgardianFailure("Veritabanı kayıt hatası."));
      }
    } catch (e) {
      emit(AsgardianFailure("Kayıt sırasında beklenmedik bir hata oluştu: $e"));
      print(e);
    }
  }
}
