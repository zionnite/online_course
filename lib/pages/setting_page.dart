import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:online_course/controllers/product_controller.dart';
import 'package:online_course/controllers/user_controller.dart';
import 'package:online_course/pages/setting/change_password.dart';
import 'package:online_course/pages/setting/my_store.dart';
import 'package:online_course/pages/setting/open_a_store.dart';
import 'package:online_course/pages/setting/security.dart';
import 'package:online_course/utils/custom_colors.dart';
import 'package:online_course/utils/custom_dialog_pop.dart';
import 'package:online_course/utils/util_launcher.dart';
import 'package:online_course/widget/profile_button_widget.dart';
import 'package:online_course/widget/textFieldWidget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'setting/edit_profile.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  final productController = ProductController().getXID;
  final userController = UserController().getXID;
  TextEditingController passwordController = TextEditingController();
  final String websiteID = '0ba48f9a-3159-4a42-b1d1-24d49df5a3ec';

  bool isUserLogin = false;
  String? email;
  String? chatKey;
  String? phoneNumber;
  String? isSeller;
  String? user_id;
  String? full_name;

  initStateData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var isUserLogin1 = prefs.getBool('isUserLogin') ?? false;
    var email1 = prefs.getString('email');
    var phoneNumber1 = prefs.getString('phone');
    var isSeller1 = prefs.getString('isSeller');
    var user_id1 = prefs.getString('user_id');
    var full_name1 = prefs.getString('full_name');

    setState(() {
      isUserLogin = isUserLogin1;
      email = email1;
      phoneNumber = phoneNumber1;
      isSeller = isSeller1;
      user_id = 'user_id1!';
      full_name = full_name1;
    });

    var secKey = await productController.fetchChatKey();
    if (mounted) {
      setState(() {
        chatKey = secKey;
      });
    }
    await productController.fetchCities();
  }

  @override
  void initState() {
    super.initState();
    initStateData();
  }

  bool pageLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: settingBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 70),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Settings',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  Container(),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'General',
                    style: TextStyle(
                      color: colorBlack,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_user,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Edit Profile',
                    onTap: () {
                      if (isUserLogin) {
                        Get.to(() => const EditProfile());
                      } else {
                        //Get.to(() => const SiginWidget());
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_lock,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Change Password',
                    onTap: () {
                      if (isUserLogin) {
                        Get.to(() => const ChangePassword());
                      } else {
                        //Get.to(() => const SiginWidget());
                      }
                    },
                  ),

                  // const SizedBox(height: 10),
                  // ProfileButtonWidget(
                  //   icon: const Icon(
                  //     BoxIcons.bx_wallet,
                  //     color: Colors.black54,
                  //     size: 30,
                  //   ),
                  //   title: 'Wallet',
                  //   onTap: () {
                  //     if (isUserLogin) {
                  //       Get.to(() => const Wallet());
                  //     } else {
                  //       Get.to(() => const SiginWidget());
                  //     }
                  //   },
                  // ),
                  const SizedBox(height: 10),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_shield_quarter,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Security',
                    onTap: () {
                      if (isUserLogin) {
                        verifyLoginPass();
                      } else {
                        //Get.to(() => const SiginWidget());
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  (isSeller == 'yes')
                      ? ProfileButtonWidget(
                          icon: const Icon(
                            BoxIcons.bx_store,
                            color: Colors.black54,
                            size: 30,
                          ),
                          title: 'My store',
                          onTap: () {
                            Get.to(() => const MyStore());
                          },
                        )
                      : Container(),
                  (isSeller == 'yes')
                      ? const SizedBox(height: 10)
                      : Container(),
                  (isSeller == 'no')
                      ? ProfileButtonWidget(
                          icon: const Icon(
                            BoxIcons.bx_store,
                            color: Colors.black54,
                            size: 30,
                          ),
                          title: 'Open a store',
                          onTap: () {
                            Get.to(
                              () => OpenAStore(
                                userId: user_id!,
                                full_name: full_name!,
                              ),
                            );
                          },
                        )
                      : Container(),
                  (isSeller == 'no') ? const SizedBox(height: 30) : Container(),
                  Text(
                    'Others',
                    style: TextStyle(
                      color: colorBlack,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_shield,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Policy',
                    onTap: () {
                      //Get.to(() => const Policy());
                    },
                  ),
                  const SizedBox(height: 10),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_support,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Help & Support',
                    onTap: () async {
                      // await FlutterCrispChat.openCrispChat(
                      //   config: config,
                      // );
                      await UtilLauncher().myUrlLauncher(
                        url: 'https://wa.me/+2349027243282',
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_id_card,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'ID { $phoneNumber }',
                    onTap: () {},
                    showTrailing: false,
                  ),
                  const SizedBox(height: 10),
                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_id_card,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Dashboard',
                    onTap: () {
                      //Get.to(() => Dashboard());
                    },
                    showTrailing: false,
                  ),
                  const SizedBox(height: 10),

                  ProfileButtonWidget(
                    icon: const Icon(
                      BoxIcons.bx_id_card,
                      color: Colors.black54,
                      size: 30,
                    ),
                    title: 'Listing',
                    onTap: () {
                      //Get.to(() => ListingProduct());
                    },
                    showTrailing: false,
                  ),
                  const SizedBox(height: 10),

                  (isUserLogin)
                      ? ProfileButtonWidget(
                          icon: const Icon(
                            BoxIcons.bx_log_out,
                            color: Colors.red,
                            size: 30,
                          ),
                          title: 'Logout',
                          titleColor: Colors.red,
                          onTap: () {
                            CustomDialogPop().confirmDialogBottom(
                              onClick: () async {
                                SharedPreferences prefs =
                                    await SharedPreferences.getInstance();
                                prefs.setBool('isUserLogin', false);
                                prefs.setBool('isGuestLogin', false);
                                prefs.setString('user_id', '0');
                                //Get.offAll(() => const WelcomePage());
                              },
                              title: 'Logout',
                              message: 'Are you sure you want to logout',
                              isGif: false,
                            );
                          },
                          showTrailing: false,
                        )
                      : ProfileButtonWidget(
                          icon: const Icon(
                            BoxIcons.bx_log_in,
                            color: Colors.red,
                            size: 30,
                          ),
                          title: 'Login',
                          titleColor: Colors.red,
                          onTap: () {
                            //Get.offAll(() => const Login());
                          },
                          showTrailing: false,
                        ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  verifyLoginPass() {
    Get.bottomSheet(
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 0.0),
          child: Container(
            height: 400,
            color: Colors.white,
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    color: colorBlack,
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 10,
                    ),
                    height: 50,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5.0),
                          child: const Text(
                            'Enter Login Password',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Text(
                            'X',
                            style: TextStyle(color: colorWhite, fontSize: 20),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    // color: kSecondaryColor,
                    margin: const EdgeInsets.only(top: 20, bottom: 0),
                    // height: 150,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: TextFiledWidget(
                              controller: passwordController,
                              prefixIcon: BoxIcons.bx_key,
                              hintText: 'Password',
                              formName: 'Login Password',
                              isPass: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      Get.back();
                      setState(() {
                        pageLoading = true;
                      });
                      bool status = await userController.verifyLoginPass(
                        email: email!,
                        password: passwordController.text,
                      );
                      if (status) {
                        setState(() {
                          pageLoading = false;
                        });
                        setState(() {
                          passwordController.text = '';
                        });
                        Get.to(() => const Security());
                      } else {
                        setState(() {
                          pageLoading = false;
                          passwordController.text = '';
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.only(bottom: 40),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25.0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: colorBlack,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Verify Password',
                                  style: TextStyle(color: colorWhite),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(width: 5),
                                const Icon(
                                  BoxIcons.bx_key,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
