import 'package:get/get.dart';
import 'package:online_course/models/ads_slide_data_model.dart';
import 'package:online_course/models/slideing_offers_model.dart';
import 'package:online_course/services/api_service.dart';

class SliderController extends GetxController {
  SliderController get getXID => Get.find<SliderController>();
  var isSliderProcessing = 'null'.obs;
  var isAdSliderProcessing = 'null'.obs;
  var sliderList = <SlideDatum>[].obs;
  var sliderAdList = <AdSlideDatum>[].obs;

  @override
  void onInit() async {
    super.onInit();
    getSlider();
    getAdSlider();
  }

  getSlider() async {
    var seeker = await ApiServices.getSlider();
    if (seeker != null) {
      isSliderProcessing.value = 'yes';
      sliderList.value = seeker.cast<SlideDatum>();
    } else {
      isSliderProcessing.value = 'no';
    }
  }

  getAdSlider() async {
    var seeker = await ApiServices.getAdSlider();
    if (seeker != null) {
      isAdSliderProcessing.value = 'yes';
      sliderAdList.value = seeker.cast<AdSlideDatum>();
    } else {
      isAdSliderProcessing.value = 'no';
    }
  }
}
