import 'package:flutter/material.dart';
import 'package:yoga_meditation_app/modules/widget/yogadrawer.dart';
import 'package:yoga_meditation_app/utlis/appconstant.dart';
import 'package:yoga_meditation_app/utlis/apputils.dart';
import 'package:yoga_meditation_app/utlis/notification_service.dart';
import 'package:yoga_meditation_app/utlis/yoga_text.dart';

class HomePage extends StatefulWidget {
  final String name;

  HomePage({super.key, required this.name});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<DateTime> next10Days = [];
  int selectedDateIndex = 0;
  @override
  void initState() {
    super.initState();
    NotificationService.requestPermission();
    _generateNext10Days();
  }

  void _generateNext10Days() {
    final now = DateTime.now();
    next10Days = List.generate(10, (index) => now.add(Duration(days: index)));
  }

  String _getWeekdayName(DateTime date) {
    const weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return weekdays[date.weekday % 7];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      backgroundColor: Appconstant().hexToColor(
        Appconstant.app_background_color,
      ),
      body: Container(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 120,
                          width: 120,
                          child: Image.asset(
                            'lib/assets/image/circle.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(width: 10), // Spacing between images
                        SizedBox(
                          height: 30,
                          width: 30,
                          child: Image.asset(
                            'lib/assets/image/circle.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(width: 10), // Spacing between images
                      ],
                    ),
                  ],
                ),
                Positioned(
                  top: 10,
                  right: 0,
                  child: Image.asset(
                    'lib/assets/image/meditation.png',
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Builder(
                    builder: (context) => IconButton(
                      icon: Icon(Icons.settings, size: 32),
                      tooltip: 'Change Language',
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  )
                ),

                Positioned(
                  top: 60,
                  left: 10,
                  child: Column(
                    children: [
                      YogaText(
                        text: AppUtils().getLocalizationString().namaste,
                        fontSize: 38,
                      ),
                      YogaText(text: widget.name, isBold: true, fontSize: 38),
                    ],
                  ),
                ),
                Positioned(
                  top: 230, // Below the image
                  left: 5,
                  right: 5,
                  bottom: 0,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Horizontal Date Picker
                        SizedBox(
                          height: 75,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: next10Days.length,
                            itemBuilder: (context, index) {
                              final date = next10Days[index];
                              final isSelected = index == selectedDateIndex;

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedDateIndex = index;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(right: 12),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Appconstant().hexToColor(
                                            Appconstant.buttoncolorbg,
                                          )
                                        : Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      YogaText(
                                        text: '${date.day}',
                                        isBold: true,
                                        fontSize: 22,
                                      ),

                                      YogaText(
                                        text: _getWeekdayName(date),
                                        fontSize: 12,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        // Optionally add task list here
                        const SizedBox(height: 20),

                        _buildTaskCard(
                          title: "Breathing Exercise",
                          time: "2 min",
                          imagePath: 'lib/assets/image/gym.jpg',
                        ),
                        _buildTaskCard(
                          title: "Yoga Class",
                          time: "2 min",
                          imagePath: 'lib/assets/image/yoga.jpg',
                        ),
                        _buildTaskCard(
                          title: "Guided Meditation",
                          time: "2 min",
                          imagePath: 'lib/assets/image/guide2.jpg',
                        ),
                        // You can use ListView.builder or Column with task cards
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

  Widget _buildTaskCard({
    required String title,
    required String time,
    required String imagePath,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                YogaText(
                  text: title,
                  isBold: true,
                  fontSize: 18,
                  color: Colors.black,
                ),

                const SizedBox(height: 8),
                Row(
                  children: [
                    Opacity(
                      opacity: 0.8,
                      child: const Icon(
                        Icons.access_time,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 5),
                    YogaText(
                      text: time,
                      isBold: true,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
