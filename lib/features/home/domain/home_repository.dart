import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/home/domain/home_content.dart';

abstract interface class HomeRepository {
  Future<Result<HomeContent>> load();
}
