import 'package:get/get.dart';
import 'package:online_course/models/account_model.dart';
import 'package:online_course/models/wallet_model.dart';
import 'package:online_course/services/api_service.dart';

class WalletController extends GetxController {
  WalletController get getXID => Get.find<WalletController>();
  var accountStatusCounter = <AccountModel>[].obs;
  var isDashboardProcessing = 'null'.obs;

  var isTransactionProcessing = 'null'.obs;
  var isMoreDataAvailable = true.obs;
  var walletList = <WalletDatum>[].obs;

  @override
  void onInit() async {
    super.onInit();
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // user_id = prefs.getString('user_id');
    // admin_status = prefs.getBool('admin_status');
    // await fetchTransaction(page_num);
  }

  getWallet(userId, adminStatus) async {
    var seeker = await ApiServices.getWalletDetail(userId, adminStatus);
    if (seeker != null) {
      isDashboardProcessing.value = 'yes';
      accountStatusCounter.value = seeker.cast<AccountModel>();
    } else {
      isDashboardProcessing.value = 'no';
    }
  }

  fetchTransaction(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getWalletTransaction(
      pageNum,
      user_id,
      admin_status,
    );

    if (seeker != null) {
      isTransactionProcessing.value = 'yes';
      walletList.value = seeker.cast<WalletDatum>();
    } else {
      isTransactionProcessing.value = 'no';
    }
  }

  fetchTransactionMore(pageNum, user_id, admin_status) async {
    var seeker = await ApiServices.getWalletTransaction(
      pageNum,
      user_id,
      admin_status,
    );
    if (seeker != null) {
      walletList.addAll(seeker.cast<WalletDatum>());
    } else {}
  }
}
