import 'package:get_storage/get_storage.dart';

class BoxService {
  final GetStorage box = GetStorage();

  void write(String key, dynamic value) => box.write(key, value);
  T? read<T>(dynamic key) => box.read<T>(key);
  void delete() => box.erase();
  bool hasData<T>(dynamic key) => box.hasData(key);
}
