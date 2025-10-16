import 'dart:convert';

import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/languge_step.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/common/text_field/custom_text_field.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:scroll_datetime_picker/scroll_datetime_picker.dart';
import 'package:http/http.dart' as http;

class EnterDetailsPage extends StatefulWidget {
  const EnterDetailsPage({super.key});

  @override
  EnterDetailsPageState createState() => EnterDetailsPageState();
}

class EnterDetailsPageState extends State<EnterDetailsPage> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final AuthController auth = Get.put(AuthController());

  final List<Widget> _formSteps = [
    NameStep(),
    GenderStep(),
    BirthDateStep(),
    BirthTimeStep(),
    BirthPlaceStep(),
    const LanguageStep(),
  ];

  void _nextPage() {
    if (_currentStep == 0) {
      if (auth.name.text.isEmpty) {
        Utils.showToast("Please enter your name", isSuccess: false);
        return;
      }
    } else if (_currentStep == 1 && auth.gender.isEmpty) {
      Utils.showToast("Please select your gender", isSuccess: false);
      return;
    } else if (_currentStep == 4 && auth.birthPlace.text.isEmpty) {
      Utils.showToast("Please enter your place of birth", isSuccess: false);
      return;
    }

    if (_currentStep < _formSteps.length - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else if (_currentStep == _formSteps.length - 1) {}
  }

  void _previousPage() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const CustomText(
          textKey: 'Enter your details',
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: _previousPage,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
          child: Column(
            children: [
              StepIndicator(
                  currentStep: _currentStep, totalSteps: _formSteps.length),
              Container(
                height: Get.height * 0.68,
                child: PageView.builder(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _formSteps.length,
                  itemBuilder: (context, index) => _formSteps[index],
                ),
              ),
              height20,
              _currentStep == _formSteps.length - 1
                  ? Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          auth.updateProfile(isFirst: true);
                        },
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: CustomText(
                                    textKey: "Let’s go",
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Icon(Icons.arrow_forward,
                                    color: Colors.white, size: 20),
                                SizedBox(
                                  width: 10,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 30),
                          child: CircleAvatar(
                            backgroundColor: AppTheme.primaryColor,
                            radius: 28,
                            child: IconButton(
                              icon: _currentStep == _formSteps.length - 1
                                  ? const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        CustomText(
                                          textKey: 'Lets',
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                        Icon(Icons.arrow_forward,
                                            color: Colors.white, size: 18),
                                      ],
                                    )
                                  : const Icon(Icons.arrow_forward,
                                      color: Colors.white),
                              onPressed: _nextPage,
                            ),
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const StepIndicator({required this.currentStep, required this.totalSteps});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        final isActive = currentStep == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          height: 6,
          width: isActive ? 50 : 15,
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primaryColor : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class NameStep extends StatelessWidget {
  final TextEditingController _nameController = TextEditingController();
  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Form(
        key: auth.formKeyName,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomText(
              textKey: 'What is your name?',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: auth.name,
              hintText: 'Name',
            ),
          ],
        ),
      ),
    );
  }
}

class GenderStep extends StatefulWidget {
  @override
  _GenderStepState createState() => _GenderStepState();
}

class _GenderStepState extends State<GenderStep> {
  String? selectedGender;
  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(
            textKey: 'What is your gender?',
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppTheme.primaryColor,
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              genderOption('Male', Icons.male),
              genderOption('Female', Icons.female),
            ],
          )
        ],
      ),
    );
  }

  Widget genderOption(String gender, IconData icon) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          auth.gender.value = gender;
        },
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: auth.gender.value == gender
                  ? AppTheme.primaryColor
                  : AppTheme.primaryColor.withOpacity(0.1),
              child: Icon(icon,
                  color: auth.gender.value == gender
                      ? Colors.white
                      : AppTheme.primaryColor,
                  size: 50),
            ),
            const SizedBox(height: 10),
            CustomText(
                textKey: gender, color: AppTheme.primaryColor, fontSize: 18),
          ],
        ),
      ),
    );
  }
}

class BirthDateStep extends StatefulWidget {
  @override
  _BirthDateStepState createState() => _BirthDateStepState();
}

class _BirthDateStepState extends State<BirthDateStep> {
  DateTime time = DateTime(2001, 1, 1);
  final AuthController auth = Get.find();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        height15,
        CustomText(
          textKey: "Select your birth date",
          color: AppTheme.primaryColor,
          fontSize: 18,
        ),
        height15,
        ScrollDateTimePicker(
          itemExtent: 50,
          style: DateTimePickerStyle(
              activeDecoration: BoxDecoration(
            border: Border.all(color: AppTheme.primaryColor),
          )),
          infiniteScroll: true,
          dateOption: DateTimePickerOption(
            dateFormat: DateFormat('yyyy MMM dd'), // ✅ This works now
            minDate: DateTime(1900),
            maxDate: DateTime.now(),
            initialDate: time,
          ),
          onChange: (datetime) => setState(() {
            auth.birthDate.text = datetime.toString().split(' ')[0];
            print("dob = ${auth.birthDate.text}");
          }),
        ),
      ],
    );
  }
}

class BirthTimeStep extends StatefulWidget {
  @override
  State<BirthTimeStep> createState() => _BirthTimeStepState();
}

class _BirthTimeStepState extends State<BirthTimeStep> {
  final AuthController auth = Get.find();
  TimeOfDay selectedTime = const TimeOfDay(hour: 12, minute: 0);

  @override
  Widget build(BuildContext context) {
    DateTime initialTime =
        DateTime(2000, 1, 1, selectedTime.hour, selectedTime.minute);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomText(
          textKey: "Select your birth time",
          color: AppTheme.primaryColor,
          fontSize: 18,
        ),
        const SizedBox(height: 15),
        ScrollDateTimePicker(
          itemExtent: 50,
          // scrollDirection: Axis.horizontal,
          style: DateTimePickerStyle(
            activeDecoration: BoxDecoration(
              border: Border.all(color: AppTheme.primaryColor),
            ),
          ),
          dateOption: DateTimePickerOption(
            dateFormat: DateFormat('hh:mm a'),
            minDate: DateTime(2000, 1, 1, 0, 0),
            maxDate: DateTime(2000, 1, 1, 23, 59),
            initialDate: initialTime,
            // mode: DateTimePickerMode.time,
          ),
          onChange: (datetime) {
            setState(() {
              selectedTime = TimeOfDay.fromDateTime(datetime);
              auth.birthTime.text = DateFormat('hh:mm:ss').format(datetime);
              print("dob = ${auth.birthTime.text}");
            });
          },
        ),
        Obx(
          () => Row(
            children: [
              Checkbox(
                value: auth.exactTimeUnknown.value,
                onChanged: (value) {
                  auth.exactTimeUnknown.value = value ?? false;
                  print("value - ${auth.exactTimeUnknown.value}");
                },
                activeColor: AppTheme.primaryColor,
              ),
              const CustomText(
                textKey: "I don't know the exact time",
                color: AppTheme.primaryColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

//     padding: const EdgeInsets.symmetric(vertical: 20.0),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CustomText(
//           textKey: title,
//           fontSize: 20,
//           fontWeight: FontWeight.w500,
//           color: AppTheme.primaryColor,
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: List.generate(columns.length, (colIndex) {
//             return Expanded(
//               child: Container(
//                 height: 120,
//                 margin: const EdgeInsets.symmetric(horizontal: 6),
//                 child: Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(vertical: 8),
//                       alignment: Alignment.center,
//                       decoration: const BoxDecoration(
//                         border: Border(
//                             bottom: BorderSide(color: AppTheme.primaryColor)),
//                       ),
//                       child: CustomText(
//                         textKey: columns[colIndex][0],
//                         color: AppTheme.primaryColor,
//                       ),
//                     ),
//                     Expanded(
//                       child: ListView.builder(
//                         scrollDirection: Axis.vertical,
//                         itemCount: columns[colIndex].length,
//                         itemBuilder: (context, index) {
//                           return GestureDetector(
//                             onTap: () {
//                               if (colIndex == 0)
//                                 selectedMonth = columns[colIndex][index];
//                               if (colIndex == 1)
//                                 selectedDay = columns[colIndex][index];
//                               if (colIndex == 2)
//                                 selectedYear = columns[colIndex][index];
//                               onSelectionChanged(
//                                   selectedMonth, selectedDay, selectedYear);
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 8),
//                               alignment: Alignment.center,
//                               decoration: BoxDecoration(
//                                 border: Border(
//                                     bottom: BorderSide(
//                                         color: AppTheme.primaryColor
//                                             .withOpacity(0.3))),
//                               ),
//                               child: CustomText(
//                                 textKey: columns[colIndex][index],
//                                 color: AppTheme.primaryColor,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }),
//         ),
//       ],
//     ),
//   );
// }

class BirthPlaceStep extends StatefulWidget {
  @override
  State<BirthPlaceStep> createState() => _BirthPlaceStepState();
}

class _BirthPlaceStepState extends State<BirthPlaceStep> {
  final AuthController auth = Get.find();
  List<dynamic> suggestions = [];
  bool isLoading = false;

  void _onSearchChanged(String query) async {
    if (query.length < 3) {
      setState(() => suggestions = []);
      return;
    }

    setState(() => isLoading = true);

    final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&addressdetails=1&limit=5&countrycodes=in');

    final response = await http
        .get(uri, headers: {'User-Agent': 'FlutterLocationSearchApp'});

    if (response.statusCode == 200) {
      final results = json.decode(response.body);
      setState(() {
        suggestions = results;
        isLoading = false;
      });
    } else {
      setState(() {
        suggestions = [];
        isLoading = false;
      });
    }
  }

  void _selectPlace(Map place) {
    final displayName = place['display_name'];
    auth.birthPlace.text = displayName;
    setState(() => suggestions = []);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Form(
        key: auth.formKeyPlace,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Where were you born?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: auth.birthPlace,
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                hintText: "Enter your birth place",
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppTheme.primaryColor),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: AppTheme.primaryColor, width: 2),
                ),
              ),
            ),
            if (isLoading)
              const LinearProgressIndicator(color: AppTheme.primaryColor),
            const SizedBox(height: 10),
            // ✅ This Expanded is okay since it's within a Column
            Expanded(
              child: ListView.builder(
                itemCount: suggestions.length,
                itemBuilder: (context, index) {
                  final place = suggestions[index];
                  return ListTile(
                    title: Text(place['display_name']),
                    onTap: () => _selectPlace(place),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
