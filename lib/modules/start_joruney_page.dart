import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yoga_meditation_app/controller/start-journey-controller.dart';
import 'package:yoga_meditation_app/utlis/appconstant.dart';
import 'package:yoga_meditation_app/utlis/apputils.dart';
import 'package:yoga_meditation_app/utlis/yoga_text.dart';

class StartJoruneyPage extends StatefulWidget {
  const StartJoruneyPage({
    super.key,
    required this.onToggleLanguage,
    required this.selectedLanguage,
  });
  final ValueChanged<bool> onToggleLanguage;
  final String selectedLanguage;

  bool get isTamillanguage => selectedLanguage == 'ta';

  @override
  State<StartJoruneyPage> createState() => _StartJoruneyPageState();
}

class _StartJoruneyPageState extends State<StartJoruneyPage> {
  final controller = Get.put(StartJourneyController());
  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEAF2F2), // Light green (top)
              Color(0xFFF5F5F5), // Slightly darker green (bottom)
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              top: screenHeight * 0.3,
              child: Opacity(
                opacity: 0.8,
                child: Image.asset(
                  'lib/assets/image/start-journey.png',
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 30, right: 16, left: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (!widget.isTamillanguage)
                        YogaText(
                          text: AppUtils().getLocalizationString().best_yoga,
                          textAlign: TextAlign.center,
                          fontSize: widget.isTamillanguage ? 20 : 28,
                          color: Colors.grey,
                        ),
                      YogaText(
                        text: AppUtils()
                            .getLocalizationString()
                            .best_yoga_experience,
                        textAlign: TextAlign.center,
                        fontSize: widget.isTamillanguage ? 20 : 28,
                        isBold: true,
                      ),
                      SizedBox(height: 14),
                      YogaText(
                        text: AppUtils()
                            .getLocalizationString()
                            .best_yoga_description,
                        textAlign: TextAlign.center,
                        fontSize: widget.isTamillanguage ? 14 : 16,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 25),
                      SizedBox(
                        height: 54,
                        child: ElevatedButton(
                          onPressed: () {
                            // Handle button press
                            showDialog(
                              context: context,
                              barrierDismissible:
                                  false, // ⛔ Tap outside doesn't dismiss
                              builder: (context) => nameInputDialog(context),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(
                              0xFFEB784E,
                            ), // Orange background
                            foregroundColor: Colors.white, // Text color
                            padding: EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                30,
                              ), // Rounded corners
                            ),
                            elevation: 4, // Subtle shadow
                          ),
                          child: YogaText(
                            text: AppUtils()
                                .getLocalizationString()
                                .start_journey,
                            isBold: true,
                            color: Colors.white,
                            fontSize: widget.isTamillanguage ? 16 : 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Positioned(
            //   top: 20,
            //   right: 20,
            //   child: GestureDetector(
            //     onTap: () {
            //       var isTamil = widget.selectedLanguage.toUpperCase() == 'EN'
            //           ? true
            //           : false;

            //       widget.onToggleLanguage(isTamil);
            //     },
            //     child: Container(
            //       padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            //       decoration: BoxDecoration(
            //         gradient: LinearGradient(
            //           colors: [
            //             Color(0xFFA8E6A3), // matches bottom of background
            //             Color(0xFFDCF5D6), // matches top of background
            //           ],
            //           begin: Alignment.bottomLeft,
            //           end: Alignment.topRight,
            //         ),
            //         borderRadius: BorderRadius.circular(30),
            //         boxShadow: [
            //           BoxShadow(
            //             color: Colors.black.withOpacity(0.15),
            //             blurRadius: 6,
            //             offset: Offset(2, 4),
            //           ),
            //         ],
            //       ),
            //       child: Row(
            //         mainAxisSize: MainAxisSize.min,
            //         children: [
            //           Icon(Icons.language, size: 18, color: Colors.black87),
            //           SizedBox(width: 8),
            //           Text(
            //             widget.selectedLanguage == 'en' ? 'தமிழ்' : 'English',
            //             style: TextStyle(
            //               fontWeight: FontWeight.w600,
            //               fontSize: 12,
            //               color: Colors.black,
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ),
            // ),
            Positioned(
              top: 20,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.language),
                tooltip: 'Change Language',
                onPressed: () {
                  bool isTamil = widget.selectedLanguage.toUpperCase() == 'EN';
                  AppUtils().onToggleLanguage!(isTamil);
                  // widget.onToggleLanguage(isTamil);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget nameInputDialog(BuildContext context) {
    // Inject controller

    return WillPopScope(
      onWillPop: () async => false, // Prevent back button dismiss
      child: AlertDialog(
        backgroundColor: Appconstant().hexToColor(
          Appconstant.app_background_color,
        ),
        title: YogaText(
          text: AppUtils().getLocalizationString().enter_your_name,
          isBold: true,
          fontSize: 20,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(
                hintText: AppUtils().getLocalizationString().yourname,
                hintStyle: TextStyle(fontFamily: 'PlayfairDisplay'),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              controller.submitName(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFEB784E), // Orange background
              foregroundColor: Colors.white, // Text color
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // Rounded corners
              ),
              elevation: 4, // Subtle shadow
            ),
            child: YogaText(
              text: AppUtils().getLocalizationString().ok,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
