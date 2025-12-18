import 'package:online_course/controllers/product_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CitySearchUtil {
  final productController = ProductController().getXID;
  late final String userId;
  late final String adminStatus;
  late final String cityName;

  refreshProductList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var user_id = prefs.getString('user_id') ?? "0";
    var admin_status = prefs.getBool('admin_status');
    var city_location = prefs.getString('city_location_id') ?? "all_city";

    userId = user_id;
    adminStatus = admin_status.toString();
    cityName = city_location.toString();

    await productController.fetchBestSellingProduct(
      pageNum: 1,
      userId: userId,
      adminStatus: adminStatus,
      cityName: cityName,
    );
    await productController.fetchFeatureProduct(pageNum: 1, userId: userId);
    await productController.fetchProduct(
      pageNum: 1,
      userId: userId,
      adminStatus: adminStatus,
      cityName: cityName,
    );
  }
}
