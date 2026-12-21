import 'package:myshop/features/home/domain/entities/home_item.dart';

abstract class HomeRepository {
  /// Throws NetworkException or ServerException.
  Future<List<HomeItem>> getHomeItems();
}
