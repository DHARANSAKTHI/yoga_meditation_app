import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yoga_meditation_app/controller/start-journey-controller.dart';
import 'package:yoga_meditation_app/utlis/appconstant.dart';
import 'package:yoga_meditation_app/utlis/apputils.dart';
import 'package:yoga_meditation_app/utlis/notification_service.dart';
import 'package:yoga_meditation_app/utlis/yoga_text.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  late bool isReminderOn;

  final controller = Get.put(StartJourneyController());

  @override
  void initState() {
    super.initState();
    // Load initial reminder state from Hive
    isReminderOn = AppUtils().getHiveBox().get(
      'reminder_enabled',
      defaultValue: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            color: Appconstant().hexToColor(Appconstant.buttoncolorbg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: Obx(() {
                     final localName = controller.name.isEmpty
                        ? AppUtils().getHiveBox().get(
                            'name',
                            defaultValue: 'User',
                          )
                        : controller.name.value;
                    return YogaText(
                      text: localName[0].toUpperCase(),
                      isBold: true,
                      fontSize: 30,
                    );
                  }),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Obx(() {
                    final localName = controller.name.isEmpty
                        ? AppUtils().getHiveBox().get(
                            'name',
                            defaultValue: 'User',
                          )
                        : controller.name.value;

                    return YogaText(
                      text:
                          '${AppUtils().getLocalizationString().hi} $localName',
                      fontSize: 20,
                      color: Colors.white,
                    );
                  }),
                ),
              ],
            ),
          ),

          // Profile Name Change
          ListTile(
            leading: Icon(Icons.person),
            title: YogaText(
              text: AppUtils().getLocalizationString().profile_name,
            ),
            onTap: () {
              // TODO: implement name change

              showDialog(
                context: context,
                barrierDismissible: false, // Prevent dismiss on tap outside
                builder: (BuildContext context) {
                  return nameInputDialog(context); // ← Your custom dialog
                },
              );
            },
          ),

          Divider(),

          // Language Toggle
          ListTile(
            leading: Icon(Icons.language),
            title: YogaText(
              text: AppUtils().getLocalizationString().change_language,
            ),
            onTap: () {
              var lang = AppUtils().getHiveBox().get("lang");
              bool istamil = lang == 'en';
              AppUtils().onToggleLanguage!(istamil);
            },
          ),

          Divider(),

          // Reminders
          ListTile(
            leading: Icon(Icons.alarm),
            title: YogaText(text: AppUtils().getLocalizationString().reminders),
            trailing: Switch(
              value: isReminderOn,
              onChanged: (value) async {
                if (value) {
                  bool permissionGranted =
                      await NotificationService.requestPermission();
                  if (permissionGranted) {
                    setState(() {
                      isReminderOn = true;
                      AppUtils().getHiveBox().put('reminder_enabled', true);
                      // Schedule notifications
                    });
                  } else {
                    // Show message and leave switch OFF
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Notification permission is required.'),
                      ),
                    );
                  }
                } else {
                  setState(() {
                    isReminderOn = false;
                    AppUtils().getHiveBox().put('reminder_enabled', false);
                    // Cancel notifications
                  });
                }
              },
            ),
            onTap: () {
              setState(() {
                isReminderOn = !isReminderOn;
                AppUtils().getHiveBox().put('reminder_enabled', isReminderOn);

                // TODO: Schedule or cancel notifications
              });
            },
          ),
        ],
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
              controller.submitName(context, isfromdrawer: true);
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
