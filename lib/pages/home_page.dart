import 'package:drop_down_list_serarch_padding/drop_down_list.dart';
import 'package:drop_down_list_serarch_padding/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:online_course/controllers/product_controller.dart';
import 'package:online_course/pages/search_course.dart';
import 'package:online_course/pages/view_course_detail.dart';
import 'package:online_course/services/city_search_util.dart';
import 'package:online_course/utils/custom_colors.dart';
import 'package:online_course/widget/custom_carousel_slider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'all_tutors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final productController = ProductController().getXID;
  TextEditingController searchController = TextEditingController();
  String keyword = '';
  // final controllers = PageController(viewportFraction: 0.8, keepPage: true);
  PageController pageController = PageController(initialPage: 0);

  TextEditingController cityLocationController = TextEditingController();

  List sliderList = [
    {
      'id': 12,
      'imgLink':
          'https://votageapp.joons-me.com/slider/images/57478acf1c3e5b7b22cd5e4acb217714.jpg',
    },
    {
      'id': 21,
      'imgLink': 'https://votageapp.joons-me.com/slider/images/pastor21.jpg',
    },
    {
      'id': 7,
      'imgLink': 'https://votageapp.joons-me.com/slider/images/winlos1.jpg',
    },
    {
      'id': 44,
      'imgLink':
          'https://votageapp.joons-me.com/slider/images/d4f14b65cfcff86d1f7773e851635810.jpg',
    },
  ];
  loadSlider() async {
    //await sliderController.getSlider();
    //var slider = sliderController.sliderList;
    // for (int i = 0; i < slider.length; i++) {
    //   itemList.add(
    //     CarouselItem(image: NetworkImage(slider[i].imgLink.toString())),
    //   );
    // }
  }
  @override
  void initState() {
    super.initState();
    loadSlider();
    updateCitiesArray();
  }

  final List<SelectedListItem> _cityList = [];
  String cityLocation = '';
  String? cityLocationId;

  updateCitiesArray() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var city_location = prefs.getString('city_location') ?? "all_city";
    setState(() {
      cityLocation = city_location;
    });

    await productController.fetchCities();

    //update the cat list
    if (productController.cityList.isNotEmpty) {
      _cityList.add(SelectedListItem(name: 'All City', value: 'all_city'));
      for (int i = 0; i < productController.cityList.length; i++) {
        _cityList.add(
          SelectedListItem(
            name: productController.cityList[i].cityName,
            value: productController.cityList[i].cityId,
          ),
        );
      }
    }
  }

  String isServiceChip = 'mobileApp';
  double getResponsiveHeight(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    // If it's likely an iPad (width > 768)
    if (screenWidth > 768) {
      return 600;
    }
    return 200;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              decoration: BoxDecoration(color: primaryDarkColor),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    SizedBox(height: 100),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Welcome, John',
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 40),
                                ],
                              ),

                              Text(
                                'Let\'s start learning',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              SizedBox(height: 5),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: secondaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(BoxIcons.bxs_bell, color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: searchController,
                            decoration: InputDecoration(
                              hintText: "Search",
                              prefixIcon: Icon(
                                Icons.search,
                                color: primaryColor,
                              ),

                              hintStyle: const TextStyle(
                                color: Color(0xff8F9098),
                              ),
                              filled: true,
                              fillColor: Color(0xffEFF1F5), // background grey
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  8,
                                ), // rounded corners
                                borderSide:
                                    BorderSide.none, // no default border
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: Colors.transparent,
                                  width: 1.5,
                                ),
                              ),
                            ),
                            style: const TextStyle(
                              color: Colors.black,
                            ), // text style
                            cursorColor: Colors.black, // cursor color
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return "This field cannot be empty";
                            //   }
                            //   return null;
                            // },
                            onChanged: (val) {
                              setState(() {
                                keyword = searchController.text;
                              });
                            },
                            onSubmitted: (val) {
                              setState(() {
                                searchController.text = '';
                              });

                              Get.to(() => SearchCourse(keyword: keyword));
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            // Get.to(() => FilterPage());
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18.0,
                                vertical: 16.5,
                              ),
                              child: Icon(
                                FontAwesome.filter_solid,
                                color: primaryColor,
                                size: 17,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            //Slider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Special Offer',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'See All',
                        style: TextStyle(
                          color: colorYellow,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),

                  CustomCarouselSlider(
                    imageUrls: sliderList
                        .map((slider) => slider['imgLink'].toString())
                        .toList(),
                    height: getResponsiveHeight(context),
                    width: MediaQuery.of(context).size.width,
                    autoplay: true,
                    autoplayDuration: const Duration(seconds: 4),
                    showIndicators: true,
                    indicatorActiveColor: Colors.yellow.shade700,
                    indicatorInactiveColor: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(12),
                    fit: BoxFit.cover,
                    // margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 0,
                    ),
                    onImageTap: (index) {
                      final courseId = sliderList[index]['id'];
                      print('courseId $courseId');
                      // Get.to(() => ViewCourseDetail(courseId: courseId));
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Services',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'See All',
                        style: TextStyle(
                          color: colorYellow,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  //services Chip
                  SizedBox(
                    height: 48,
                    child: ListView(
                      padding: EdgeInsets.all(0),
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      physics: ClampingScrollPhysics(),
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isServiceChip = 'mobileApp';
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isServiceChip == 'mobileApp'
                                  ? primaryDarkColor
                                  : colorWhite,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: colorGrey, width: 0.4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 6.0,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: isServiceChip == 'mobileApp'
                                          ? accentColorLight
                                          : colorGrey200,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        BoxIcons.bxs_mobile,
                                        size: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Text(
                                      'Mobile App',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: isServiceChip == 'mobileApp'
                                            ? colorWhite
                                            : colorBlack,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isServiceChip = 'webDesign';
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isServiceChip == 'webDesign'
                                  ? primaryDarkColor
                                  : colorWhite,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: colorGrey, width: 0.4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 6.0,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: isServiceChip == 'webDesign'
                                          ? accentColorLight
                                          : colorGrey200,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        FontAwesome.desktop_solid,
                                        size: 15,
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 5),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Text(
                                      'Web Design',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: isServiceChip == 'webDesign'
                                            ? colorWhite
                                            : colorBlack,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isServiceChip = 'digitalMarketing';
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isServiceChip == 'digitalMarketing'
                                  ? primaryDarkColor
                                  : colorWhite,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: colorGrey, width: 0.4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 6.0,
                              ),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isServiceChip = 'digitalMarketing';
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            isServiceChip == 'digitalMarketing'
                                            ? accentColorLight
                                            : colorGrey200,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(
                                          FontAwesome.bullhorn_solid,
                                          size: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Text(
                                      'Digital Marketing',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color:
                                            isServiceChip == 'digitalMarketing'
                                            ? colorWhite
                                            : colorBlack,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Trending courses',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => AllTutors());
                        },
                        child: Text(
                          'See All',
                          style: TextStyle(
                            color: colorYellow,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 300,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(() => ViewCourseDetail(courseId: '1'));
                          },
                          child: Material(
                            color: colorWhite,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(9.0),
                            ),
                            elevation: 0,
                            child: Container(
                              width: 300,
                              decoration: BoxDecoration(
                                color: colorWhite,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: colorGrey, width: 0),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.to(
                                          () => ViewCourseDetail(courseId: '1'),
                                        );
                                      },
                                      child: Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8.0,
                                            ),
                                            child: Image.asset(
                                              'assets/images/1a.jpg',
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: 170,
                                            ),
                                          ),
                                          Positioned(
                                            right: 10,
                                            top: 10,
                                            child: Container(
                                              height: 40,
                                              width: 40,
                                              decoration: BoxDecoration(
                                                color: accentColor,
                                                border: Border.all(
                                                  color: accentColor,
                                                  width: 0.1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Icon(
                                                BoxIcons.bxs_bookmark,
                                                color: primaryColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: colorGrey100,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              'Apartment',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: secondaryColor,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  BoxIcons.bxs_star,
                                                  color: colorOrangeAccent,
                                                  size: 16,
                                                ),
                                                Text(
                                                  '4.5',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    // color: Colors.blue,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      'Woodland Apartments',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 5),

                                    Row(
                                      children: [
                                        Text(
                                          "\$1500",
                                          style: TextStyle(
                                            color: secondaryColor,
                                          ),
                                        ),
                                        Text(
                                          "/Month",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => Container());
                          },
                          child: Material(
                            color: colorWhite,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(9.0),
                            ),
                            elevation: 0,
                            child: Container(
                              width: 350,
                              decoration: BoxDecoration(
                                color: colorWhite,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: colorGrey, width: 0),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.to(() => Container());
                                      },
                                      child: Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8.0,
                                            ),
                                            child: Image.asset(
                                              'assets/images/1a.jpg',
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: 170,
                                            ),
                                          ),
                                          Positioned(
                                            right: 10,
                                            top: 10,
                                            child: Container(
                                              height: 40,
                                              width: 40,
                                              decoration: BoxDecoration(
                                                color: accentColor,
                                                border: Border.all(
                                                  color: accentColor,
                                                  width: 0.1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Icon(
                                                BoxIcons.bxs_bookmark,
                                                color: primaryColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: colorGrey100,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              'Apartment',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: secondaryColor,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  BoxIcons.bxs_star,
                                                  color: colorOrangeAccent,
                                                  size: 16,
                                                ),
                                                Text(
                                                  '4.5',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    // color: Colors.blue,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      'Woodland Apartments',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 5),

                                    Row(
                                      children: [
                                        Text(
                                          "\$1500",
                                          style: TextStyle(
                                            color: secondaryColor,
                                          ),
                                        ),
                                        Text(
                                          "/Month",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => Container());
                          },
                          child: Material(
                            color: colorWhite,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(9.0),
                            ),
                            elevation: 0,
                            child: Container(
                              width: 350,
                              decoration: BoxDecoration(
                                color: colorWhite,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: colorGrey, width: 0),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.to(() => Container());
                                      },
                                      child: Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8.0,
                                            ),
                                            child: Image.asset(
                                              'assets/images/1a.jpg',
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: 170,
                                            ),
                                          ),
                                          Positioned(
                                            right: 10,
                                            top: 10,
                                            child: Container(
                                              height: 40,
                                              width: 40,
                                              decoration: BoxDecoration(
                                                color: accentColor,
                                                border: Border.all(
                                                  color: accentColor,
                                                  width: 0.1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Icon(
                                                BoxIcons.bxs_bookmark,
                                                color: primaryColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: colorGrey100,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              'Apartment',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: secondaryColor,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  BoxIcons.bxs_star,
                                                  color: colorOrangeAccent,
                                                  size: 16,
                                                ),
                                                Text(
                                                  '4.5',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    // color: Colors.blue,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      'Woodland Apartments',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 5),

                                    Row(
                                      children: [
                                        Text(
                                          "\$1500",
                                          style: TextStyle(
                                            color: secondaryColor,
                                          ),
                                        ),
                                        Text(
                                          "/Month",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Top Specialist',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => AllTutors());
                        },
                        child: Text(
                          'See All',
                          style: TextStyle(
                            color: colorYellow,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 190,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.all(0),
                      shrinkWrap: true,
                      physics: ClampingScrollPhysics(),
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.grey.shade500,
                                  width: 0.3,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 40,
                                  bottom: 20,
                                  left: 18.0,
                                  right: 18.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundImage: AssetImage(
                                        'assets/images/2a.jpg',
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Nosakhare Zionnite',
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'Digital MarketerMarketerMarketerMarketerMarketerMarketer',
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade800,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    // SizedBox(height: 5),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.grey.shade500,
                                  width: 0.3,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 40,
                                  bottom: 20,
                                  left: 18.0,
                                  right: 18.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundImage: AssetImage(
                                        'assets/images/2a.jpg',
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Nosakhare Zionnite',
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'Digital MarketerMarketerMarketerMarketerMarketerMarketer',
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade800,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    // SizedBox(height: 5),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.grey.shade500,
                                  width: 0.3,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 40,
                                  bottom: 20,
                                  left: 18.0,
                                  right: 18.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundImage: AssetImage(
                                        'assets/images/2a.jpg',
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Nosakhare Zionnite',
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'Digital MarketerMarketerMarketerMarketerMarketerMarketer',
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade800,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    // SizedBox(height: 5),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  getCityList() {
    return DropDownState(
      DropDown(
        bottomSheetTitle: const Text(
          "City Location",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
        ),
        submitButtonChild: const Text(
          'Done',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        data: _cityList,
        selectedItems: (List<dynamic> selectedList) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          List<String> list = [];
          for (var item in selectedList) {
            if (item is SelectedListItem) {
              list.add(item.name);
              setState(() {
                cityLocation = item.name;
                cityLocationController.text = item.name;
                cityLocationId = item.value;

                prefs.setString('city_location', item.name);
                prefs.setString('city_location_id', item.value!);
                CitySearchUtil().refreshProductList();
              });
            }
          }
        },
        enableMultipleSelection: false,
        dropDownBackgroundColor: Colors.white,
      ),
    ).showModal(context);
  }
}
