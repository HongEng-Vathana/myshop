import 'package:get/get.dart';
import 'package:myshop/core/network/api_client.dart';
import 'package:myshop/features/home/data/datasources/home_remote_datasource.dart';
import 'package:myshop/features/home/data/repositories/home_repository_impl.dart';
import 'package:myshop/features/home/domain/repositories/home_repository.dart';
import 'package:myshop/features/home/domain/usecases/get_home_items.dart';
import 'package:myshop/features/home/presentation/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut<HomeRepository>(
        () => HomeRepositoryImpl(Get.find<HomeRemoteDataSource>()));
    Get.lazyPut(() => GetHomeItems(Get.find<HomeRepository>()));
    Get.lazyPut(() => HomeController(Get.find<GetHomeItems>()));
  }
}
