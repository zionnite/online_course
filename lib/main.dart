import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:online_course/pages/all_course.dart';
import 'package:online_course/pages/home_page.dart';
import 'package:online_course/pages/my_course.dart';
import 'package:online_course/pages/setting_page.dart';
import 'package:online_course/utils/custom_colors.dart';

import 'controllers/category_controller.dart';
import 'controllers/order_controller.dart';
import 'controllers/product_controller.dart';
import 'controllers/slider_controller.dart';
import 'controllers/splash_controller.dart';
import 'controllers/user_controller.dart';
import 'controllers/wallet_controller.dart';
import 'pages/wish_list.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize controllers
  Get.put(ProductController());
  Get.put(SplashController());
  Get.put(UserController());
  Get.put(WalletController());
  Get.put(SliderController());
  Get.put(CategoryController());
  Get.put(OrderController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentPage = 0;
  List<TabItem> items = [
    const TabItem(icon: BoxIcons.bxs_home_alt_2, title: 'Home'),
    const TabItem(icon: FontAwesome.book_open_solid, title: 'All Course'),
    const TabItem(icon: FontAwesome.book_open_solid, title: 'My Course'),
    const TabItem(icon: BoxIcons.bxs_bookmark, title: 'Wish'),
    const TabItem(icon: FontAwesome.hospital_user_solid, title: 'Reviews'),
  ];
  List pages = [HomePage(), AllCourse(), MyCourse(), WishList(), SettingPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomBarDefault(
        items: items,
        top: 18,
        iconSize: 18,
        backgroundColor: primaryDarkColor,
        color: Colors.white,
        colorSelected: Color(0xff77B0AA),
        // titleStyle: TextStyle(fontSize: 12),
        indexSelected: currentPage,
        onTap: (int index) => setState(() {
          currentPage = index;
        }),
      ),
      body: pages[currentPage],
    );
  }
}
