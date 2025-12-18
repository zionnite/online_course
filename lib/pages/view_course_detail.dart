import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:online_course/pages/review_summary.dart';
import 'package:online_course/pages/view_tutor.dart';
import 'package:online_course/pages/view_user.dart';
import 'package:online_course/pages/view_video.dart';
import 'package:online_course/utils/custom_colors.dart';
import 'package:readmore/readmore.dart';

class ViewCourseDetail extends StatefulWidget {
  const ViewCourseDetail({super.key, required this.courseId});
  final String courseId;

  @override
  State<ViewCourseDetail> createState() => _ViewCourseDetailState();
}

class _ViewCourseDetailState extends State<ViewCourseDetail> {
  var currentTap = 'about';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        height: 100,
        decoration: BoxDecoration(
          color: colorWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          border: Border(
            left: BorderSide(color: colorGrey, width: 0.3),
            top: BorderSide(color: colorGrey, width: 0.3),
            bottom: BorderSide(color: colorGrey, width: 0.3),
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 18.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Price',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          '\$5,000',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.to(
                    () => ReviewSummary(),
                    transition: Transition.downToUp,
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 40.0,
                      ),
                      child: Text(
                        'Enroll Now',
                        style: TextStyle(color: colorWhite),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/images/1a.jpg',
                  height: 400,
                  fit: BoxFit.cover,
                ),
                //top left
                Positioned(
                  top: 60,
                  left: 20,
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorWhite,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Icon(
                          BoxIcons.bx_chevron_left,
                          size: 30,
                          color: colorBlack,
                        ),
                      ),
                    ),
                  ),
                ),
                //top right
                Positioned(
                  top: 60,
                  right: 80,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorWhite,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: Icon(
                          BoxIcons.bxs_share,
                          // size: 30,
                          color: colorBlack,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 60,
                  right: 20,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorWhite,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: Icon(
                          BoxIcons.bxs_bookmark,
                          // size: 30,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),

                //bottom
                Positioned(
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.all(0),
                    height: 20,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: colorWhite,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(60),
                        topLeft: Radius.circular(60),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 8.0,
                          ),
                          child: Text(
                            'Mobile Development',
                            style: TextStyle(
                              color: primaryDarkColor,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              BoxIcons.bxs_star,
                              color: colorOrangeAccent,
                              size: 15,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '4.5 (435 Reviews)',
                              style: TextStyle(
                                fontSize: 15,
                                color: colorGrey700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Designing Thinking Fundamental',
                    style: TextStyle(
                      color: colorBlack,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              BoxIcons.bx_user,
                              color: colorGrey600,
                              size: 20,
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                'Robert GreenGreenGreenGreenGreenGreen',
                                style: TextStyle(fontSize: 14),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              BoxIcons.bx_play_circle,
                              color: colorGrey600,
                              size: 20,
                            ),
                            SizedBox(width: 5),
                            Text('32 Lessons', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              BoxIcons.bx_award,
                              color: colorGrey600,
                              size: 20,
                            ),
                            SizedBox(width: 5),
                            Text('Certificate', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            currentTap = 'about';
                          });
                        },
                        child: Column(
                          children: [
                            SizedBox(
                              width: 70,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  'About',
                                  style: TextStyle(
                                    color: (currentTap == 'about')
                                        ? primaryColor
                                        : colorBlack45,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              height: 5,
                              width: 90,
                              decoration: BoxDecoration(
                                color: (currentTap == 'about')
                                    ? primaryColor
                                    : colorBlack45,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            currentTap = 'lessons';
                          });
                        },
                        child: Column(
                          children: [
                            SizedBox(
                              width: 70,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  'Lessons',
                                  style: TextStyle(
                                    color: (currentTap == 'lessons')
                                        ? primaryColor
                                        : colorBlack45,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              height: 5,
                              width: 90,
                              decoration: BoxDecoration(
                                color: (currentTap == 'lessons')
                                    ? primaryColor
                                    : colorBlack45,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            currentTap = 'reviews';
                          });
                        },
                        child: Column(
                          children: [
                            SizedBox(
                              width: 70,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  'Review',
                                  style: TextStyle(
                                    color: (currentTap == 'reviews')
                                        ? primaryColor
                                        : colorBlack45,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              height: 5,
                              width: 90,
                              decoration: BoxDecoration(
                                color: (currentTap == 'reviews')
                                    ? primaryColor
                                    : colorBlack45,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  (currentTap == 'about')
                      ? aboutWidget()
                      : (currentTap == 'lessons')
                      ? lessonsWidget()
                      : (currentTap == 'reviews')
                      ? reviewsWidget()
                      : Container(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget aboutWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About Course',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 5),

        ReadMoreText(
          'Lorem ipsum dolor sit amet, consectetur adipiscing '
          'elit. Sed do eiusmod tempor incididunt ut labore et dolore '
          'magna aliqua. Ut enim ad minim veniam, quis nostrud '
          'exercitation ullamco laboris nisi ut aliquip ex ea '
          'commodo consequat. Duis aute irure dolor in reprehenderit in '
          'voluptate velit esse cillum dolore eu fugiat nulla pariatur. '
          'Excepteur sint occaecat cupidatat non proident, sunt in culpa '
          'qui officia deserunt mollit anim id est laborum.',
          trimMode: TrimMode.Line,
          trimLines: 3,
          colorClickableText: Colors.pink,
          trimCollapsedText: 'Show more',
          trimExpandedText: 'Show less',
          moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tutor',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 3),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.to(
                            () => ViewTutor(),
                            transition: Transition.leftToRight,
                          );
                        },
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage('assets/images/3a.jpg'),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.to(() => ViewUser());
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Robert Green',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              SizedBox(height: 0),
                              Text('Design Tutor'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Row(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          color: secondaryColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Icon(
                            BoxIcons.bxs_phone_call,
                            color: accentColor,
                            size: 25,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          color: secondaryColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Icon(
                            BoxIcons.bx_mail_send,
                            color: accentColor,
                            size: 25,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 30),
        //requirements
        Text(
          'Requirements',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Language',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'English ',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 30),
        //who is this course for
        Text(
          'Who is this course for:',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 10),
        Text(
          'Language',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
        ),

        SizedBox(height: 90),
      ],
    );
  }

  Widget lessonsWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Lessons 32',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 20),

        Text(
          'Section 1 - fundamentals',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
        ),
        SizedBox(height: 5),
        Column(
          children: [
            GestureDetector(
              onTap: () {
                Get.to(() => ViewVideo());
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: colorGrey, width: 0.3),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3.0,
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(
                            '01',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Introduction to design thinking',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              '05:00',
                              style: TextStyle(fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            GestureDetector(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: colorGrey, width: 0.3),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3.0,
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(
                            '01',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Introduction to design thinking',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              '05:00',
                              style: TextStyle(fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 20),
        Text(
          'Section 2',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
        ),
        SizedBox(height: 5),
        Column(
          children: [
            GestureDetector(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: colorGrey, width: 0.3),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3.0,
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(
                            '01',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Introduction to design thinking',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              '05:00',
                              style: TextStyle(fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 80),
      ],
    );
  }

  Widget reviewsWidget() {
    return Column(
      children: [
        Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                border: Border.all(color: colorGrey400, width: 0.1),
              ),

              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage('assets/images/1a.jpg'),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'James Okafor imade',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              SizedBox(height: 5),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    BoxIcons.bxs_star,
                                    color: colorOrangeAccent,
                                    size: 20,
                                  ),
                                  Icon(
                                    BoxIcons.bxs_star,
                                    color: colorOrangeAccent,
                                    size: 20,
                                  ),
                                  Icon(
                                    BoxIcons.bxs_star,
                                    color: colorOrangeAccent,
                                    size: 20,
                                  ),
                                  Icon(
                                    BoxIcons.bxs_star,
                                    color: colorOrangeAccent,
                                    size: 20,
                                  ),
                                  Icon(
                                    BoxIcons.bx_star,
                                    color: colorOrangeAccent,
                                    size: 20,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                              ReadMoreText(
                                'Lorem ipsum dolor sit amet, consectetur adipiscing '
                                'elit. Sed do eiusmod tempor incididunt ut labore et dolore '
                                'magna aliqua. Ut enim ad minim veniam, quis nostrud '
                                'exercitation ullamco laboris nisi ut aliquip ex ea '
                                'commodo consequat. Duis aute irure dolor in reprehenderit in '
                                'voluptate velit esse cillum dolore eu fugiat nulla pariatur. '
                                'Excepteur sint occaecat cupidatat non proident, sunt in culpa '
                                'qui officia deserunt mollit anim id est laborum.',
                                trimMode: TrimMode.Line,
                                trimLines: 3,
                                colorClickableText: Colors.pink,
                                trimCollapsedText: 'Show more',
                                trimExpandedText: 'Show less',
                                moreStyle: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: MediaQuery.of(context).size.width * 2 / 3,
                decoration: BoxDecoration(
                  border: Border.all(color: colorGrey400, width: 0.1),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage('assets/images/1a.jpg'),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Author Feedback',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),

                                SizedBox(height: 5),
                                ReadMoreText(
                                  'Lorem ipsum dolor sit amet, consectetur adipiscing '
                                  'elit. Sed do eiusmod tempor incididunt ut labore et dolore '
                                  'magna aliqua. Ut enim ad minim veniam, quis nostrud '
                                  'exercitation ullamco laboris nisi ut aliquip ex ea '
                                  'commodo consequat. Duis aute irure dolor in reprehenderit in '
                                  'voluptate velit esse cillum dolore eu fugiat nulla pariatur. '
                                  'Excepteur sint occaecat cupidatat non proident, sunt in culpa '
                                  'qui officia deserunt mollit anim id est laborum.',
                                  trimMode: TrimMode.Line,
                                  trimLines: 3,
                                  colorClickableText: Colors.pink,
                                  trimCollapsedText: 'Show more',
                                  trimExpandedText: 'Show less',
                                  moreStyle: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 10),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            border: Border.all(color: colorGrey400, width: 0.1),
          ),

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage('assets/images/1a.jpg'),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'James Okafor imade',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 5),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                BoxIcons.bxs_star,
                                color: colorOrangeAccent,
                                size: 20,
                              ),
                              Icon(
                                BoxIcons.bxs_star,
                                color: colorOrangeAccent,
                                size: 20,
                              ),
                              Icon(
                                BoxIcons.bxs_star,
                                color: colorOrangeAccent,
                                size: 20,
                              ),
                              Icon(
                                BoxIcons.bxs_star,
                                color: colorOrangeAccent,
                                size: 20,
                              ),
                              Icon(
                                BoxIcons.bx_star,
                                color: colorOrangeAccent,
                                size: 20,
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          ReadMoreText(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing '
                            'elit. Sed do eiusmod tempor incididunt ut labore et dolore '
                            'magna aliqua. Ut enim ad minim veniam, quis nostrud '
                            'exercitation ullamco laboris nisi ut aliquip ex ea '
                            'commodo consequat. Duis aute irure dolor in reprehenderit in '
                            'voluptate velit esse cillum dolore eu fugiat nulla pariatur. '
                            'Excepteur sint occaecat cupidatat non proident, sunt in culpa '
                            'qui officia deserunt mollit anim id est laborum.',
                            trimMode: TrimMode.Line,
                            trimLines: 3,
                            colorClickableText: Colors.pink,
                            trimCollapsedText: 'Show more',
                            trimExpandedText: 'Show less',
                            moreStyle: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 90),
      ],
    );
  }
}
