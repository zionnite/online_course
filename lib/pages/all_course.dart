import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:online_course/utils/custom_colors.dart';

import 'view_course_detail.dart';

class AllCourse extends StatefulWidget {
  const AllCourse({super.key});

  @override
  State<AllCourse> createState() => _AllCourseState();
}

class _AllCourseState extends State<AllCourse> {
  // List courseList = [
  //   {'id': '1', 'courseName': 'Mobile App'},
  //   {'id': '2', 'courseName': 'Web Design'},
  //   {'id': '3', 'courseName': 'Digital Marketing'},
  //   {'id': '4', 'courseName': 'Others'},
  // ];

  List courseList = [
    {
      'id': '1',
      'categoryName': 'Mobile App',
      'title': 'How to train your Dragon',
      'author': 'Robert Julian',
      'price': '\$5,000',
      'categoryId': '1', // Mobile App
    },
    {
      'id': '2',
      'categoryName': 'Mobile App',
      'title': 'Flutter for Beginners',
      'author': 'Jane Doe',
      'price': '\$3,000',
      'categoryId': '1', // Mobile App
    },
    {
      'id': '3',
      'categoryName': 'Web Design',
      'title': 'Modern Web Design',
      'author': 'John Smith',
      'price': '\$4,000',
      'categoryId': '2', // Web Design
    },
    {
      'id': '4',
      'categoryName': 'Digital Marketing',
      'title': 'Digital Marketing Basics',
      'author': 'Sarah Lee',
      'price': '\$2,500',
      'categoryId': '3', // Digital Marketing
    },
  ];
  late List<Map<String, dynamic>> categories;
  String isServiceChip = '';

  @override
  void initState() {
    super.initState();
    setState(() {
      isServiceChip = courseList.first['categoryId'];
    });
    categories = {
      for (var course in courseList)
        course['categoryId']: {
          'categoryId': course['categoryId'],
          'categoryName': course['categoryName'],
        },
    }.values.toList();

    filterCourses(courseList.first['categoryId']);
  }

  List filteredCourses = [];

  void filterCourses(String categoryId) {
    filteredCourses = courseList
        .where((course) => course['categoryId'] == categoryId)
        .toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // List filteredCourses = courseList.where((course) {
    //   return (course['categoryId'] ?? '') == isServiceChip;
    // }).toList();

    return Scaffold(
      backgroundColor: colorWhite,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(height: 60),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: SizedBox(
                height: 40,
                child: ListView.builder(
                  //todo: category slider
                  padding: EdgeInsets.all(0),
                  itemCount: categories.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    // var courseId = courseList[index]['id'];
                    // var categoryId = courseList[index]['categoryId'];
                    // var courseName = courseList[index]['categoryName'];

                    final category = categories[index];
                    final categoryId = category['categoryId'];
                    final categoryName = category['categoryName'];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          isServiceChip = categoryId;
                        });

                        filterCourses(categoryId);
                      },
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: isServiceChip == categoryId
                                  ? primaryDarkColor
                                  : colorWhite,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: colorGrey, width: 0.4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 12.0,
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                    ),
                                    child: Text(
                                      categoryName,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: isServiceChip == categoryId
                                            ? colorWhite
                                            : colorBlack,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: filteredCourses.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final course = filteredCourses[index];

                return GestureDetector(
                  onTap: () {
                    Get.to(() => ViewCourseDetail(courseId: course['id']));
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: colorWhite,
                      border: Border.all(color: colorGrey400, width: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 8.0,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              'assets/images/1a.jpg',
                              width: 100,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  course['title'],
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Row(
                                  children: [
                                    Icon(BoxIcons.bx_user, size: 18),
                                    SizedBox(width: 5),
                                    Text(
                                      course['author'],
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    Text(
                                      course['price'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    SizedBox(width: 5),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: accentColor,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                          horizontal: 18.0,
                                        ),
                                        child: Text(
                                          'New Course',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: primaryColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              print('Download');
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9.0,
                                vertical: 9,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    BoxIcons.bxs_bookmark,
                                    color: primaryColor,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
