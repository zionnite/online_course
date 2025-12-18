import 'package:get/get.dart';
import 'package:online_course/models/category_model.dart';
import 'package:online_course/services/api_service.dart';

class CategoryController extends GetxController {
  CategoryController get getXID => Get.find<CategoryController>();
  var isCategoryProcessing = 'null'.obs;
  var categoryList = <CategoryDatum>[].obs;

  @override
  void onInit() async {
    super.onInit();
    getCat();
  }

  getCat() async {
    var seeker = await ApiServices.getCategory();
    if (seeker != null) {
      isCategoryProcessing.value = 'yes';
      categoryList.value = seeker.cast<CategoryDatum>();
    } else {
      isCategoryProcessing.value = 'no';
    }
  }
}
