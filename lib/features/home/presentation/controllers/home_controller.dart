import 'package:get/get.dart';
import 'package:myshop/core/error/exceptions.dart';
import 'package:myshop/features/home/domain/entities/home_item.dart';
import 'package:myshop/features/home/domain/usecases/get_home_items.dart';

class HomeController extends GetxController {
  HomeController(this._getHomeItems);
  final GetHomeItems _getHomeItems;

  final items = <HomeItem>[].obs;
  final isLoading = true.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    error.value = null;
    try {
      items.assignAll(await _getHomeItems());
    } on AppException catch (e) {
      error.value = e.message;
    } catch (_) {
      error.value = 'Something went wrong';
    } finally {
      isLoading.value = false;
    }
  }
}
