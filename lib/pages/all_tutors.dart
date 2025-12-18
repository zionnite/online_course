import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:online_course/pages/search_course.dart';
import 'package:online_course/pages/tutor_detail.dart';
import 'package:online_course/pages/view_tutor.dart';
import 'package:online_course/utils/custom_colors.dart';

class AllTutors extends StatefulWidget {
  const AllTutors({super.key});

  @override
  State<AllTutors> createState() => _AllTutorsState();
}

class _AllTutorsState extends State<AllTutors> {
  TextEditingController searchController = TextEditingController();
  String keyword = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 130,
              decoration: BoxDecoration(color: primaryColor),
              child: Column(
                children: [
                  SizedBox(height: 60),
                  Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: colorWhite,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Icon(
                                BoxIcons.bx_chevron_left,
                                color: colorBlack,
                                size: 25,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          'Tutors',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            //search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 19.0),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search Tutor",
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xff135D66),
                  ),

                  hintStyle: const TextStyle(color: Color(0xff8F9098)),
                  filled: true,
                  fillColor: Colors.white, // background grey
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8), // rounded corners
                    borderSide: BorderSide(color: colorGrey, width: 0.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: colorGrey, width: 0.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: colorGrey, width: 0.5),
                  ),
                ),
                style: const TextStyle(color: Colors.black), // text style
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
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Card(
                elevation: 1,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                ),
                child: ListView(
                  padding: EdgeInsets.all(0),
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.to(() => ViewTutor());
                      },
                      child: Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(
                                'assets/images/1a.jpg',
                              ),
                            ),
                            title: Text(
                              'James Okafor',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              'Digital Marketer',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            trailing: Text(
                              '15 Course',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ),
                          Divider(color: Colors.grey.shade300),
                        ],
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Get.to(() => TutorDetail());
                      },
                      child: Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(
                                'assets/images/1a.jpg',
                              ),
                            ),
                            title: Text(
                              'James Okafor',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              'Digital Marketer',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            trailing: Text(
                              '15 Course',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ),
                          Divider(color: Colors.grey.shade300),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => TutorDetail());
                      },
                      child: Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(
                                'assets/images/1a.jpg',
                              ),
                            ),
                            title: Text(
                              'James Okafor',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              'Digital Marketer',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            trailing: Text(
                              '15 Course',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
