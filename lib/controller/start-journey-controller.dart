import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yoga_meditation_app/main.dart';
import 'package:yoga_meditation_app/modules/home_page.dart';
import 'package:yoga_meditation_app/utlis/apputils.dart';

class StartJourneyController extends GetxController {
  var name = ''.obs;
  final nameController = TextEditingController();

  String? validateName() {
    if (nameController.text.trim().isEmpty) {
      return AppUtils().getLocalizationString().name_error;
    }
    return null;
  }

  void submitName(BuildContext context, {bool isfromdrawer = false}) {
    final error = validateName();
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      name.value = nameController.text.trim();
      AppUtils().getHiveBox().put('name', name.value);
      if (isfromdrawer) {
        Navigator.of(context).pop();
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage(name: name.value)),
        );
      }
    }
  }
}
