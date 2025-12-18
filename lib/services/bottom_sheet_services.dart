import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_course/models/orderModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

const double _bottomPaddingForButton = 10.0;
const double _buttonHeight = 56.0;
const double _buttonWidth = 200.0;
const double _pagePadding = 16.0;
const double _pageBreakpoint = 768.0;
const double _heroImageHeight = 250.0;
const Color _lightThemeShadowColor = Color(0xFFE4E4E4);
const Color _darkThemeShadowColor = Color(0xFF121212);
const Color _darkSabGradientColor = Color(0xFF313236);

class MyBottomSheetServices {
  final isDarkMode =
      MediaQuery.of(Get.context!).platformBrightness == Brightness.dark;

  SliverWoltModalSheetPage page1(
    BuildContext modalSheetContext,
    TextTheme textTheme,
    ProductDatum productModel,
  ) {
    return WoltModalSheetPage(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      heroImage: Image.asset(
        'assets/images/taping_2.png',
        width: MediaQuery.of(Get.context!).size.width,
        fit: BoxFit.cover,
      ),
      heroImageHeight: 200,
      hasSabGradient: false,
      stickyActionBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        child: InkWell(
          onTap: () async {
            // CartNotifier().addToCart(productModel);
            Navigator.of(modalSheetContext).pop();

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('isMeasurementShow', true);

            // cartItem.addToCart(productModel.copyWith(prodColors: '#00000000', prodSizes: 'null'));
          },
          child: Container(
            width: MediaQuery.of(Get.context!).size.width,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 0,
                vertical: 12.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Okay, I understand',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      //topBarTitle: Text('Pagination', style: textTheme.titleSmall),
      // isTopBarLayerAlwaysVisible: true,
      trailingNavBarWidget: IconButton(
        padding: const EdgeInsets.all(_pagePadding),
        icon: const Icon(Icons.close),
        color: isDarkMode ? Colors.white : Colors.black,
        onPressed: Navigator.of(modalSheetContext).pop,
      ),
      pageTitle: const Padding(
        padding: EdgeInsets.fromLTRB(
          _pagePadding,
          _pagePadding,
          _pagePadding,
          _bottomPaddingForButton,
        ),
        child: Text(
          'Important Notice',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 5.0),
        child: Container(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              _pagePadding,
              _pagePadding,
              _pagePadding,
              _bottomPaddingForButton,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0.0),
                  child: Container(
                    height: 450,
                    width: MediaQuery.of(Get.context!).size.width,
                    color: Colors.white,
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Before adding this item to your cart, please note:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Our creative designers use unique techniques to take measurements, ensuring the perfect fit. To avoid inconsistencies or difficulties in the measurement process, we won’t collect your measurements directly through the app.',
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Instead, once your payment is confirmed, a designer will personally reach out to confirm your visual measurements and guide you through the process.',
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Thank you for choosing us for your bespoke fashion needs!',
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
