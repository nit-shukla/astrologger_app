import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/controller/image_picker/image_picker_Controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/common/text_field/custom_text_field.dart';
import 'package:astroyoni/data/local/local_data_source.dart';
import 'package:astroyoni/data/models/filter%20copy/filter_model.dart';
import 'package:astroyoni/data/models/filter/filter_data_model.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:astroyoni/views/widgets/multi_select_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multi_select_flutter/dialog/mult_select_dialog.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  AuthController auth = Get.put(AuthController());
  ImagePickerController image = Get.put(ImagePickerController());
  AstrologerController controller = Get.put(AstrologerController());
  void _showMultiSelect(BuildContext context) async {
    final allLanguages = controller.filterData.value.data?.language ?? [];

    // Currently selected names in the text field
    final selectedNames = auth.languageCtrl.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet();

    // Pre-select Language objects that match the names
    final initialSelected = allLanguages
        .where((lang) => selectedNames.contains(lang.name?.trim()))
        .toList();

    await showDialog(
      context: context,
      builder: (ctx) {
        return MultiSelectDialog<FilterLanguage>(
          items: allLanguages
              .map((lang) => MultiSelectItem<FilterLanguage>(lang, lang.name ?? ''))
              .toList(),
          initialValue: initialSelected,
          onConfirm: (selectedLanguages) {
            setState(() {
              final selectedNames =
                  selectedLanguages.map((lang) => lang.name?.trim()).toSet();
                  auth.selectedLanguages.value = selectedLanguages;
              auth.languageCtrl.text = selectedNames.join(', ');
            });
          },
          title: const Text("Select Languages"),
          searchable: true,
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    if (controller.filterData.value.data == null) {
      controller.getFilterData();
    }
    auth.initUserData();
  }

  @override
  void dispose() {
    auth.profileImagePath.value = ''; // Clear when leaving the page
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AdditionalAppBar(
        title: 'Edit Profile',
        action: [
          GestureDetector(
              onTap: () {
                auth.updateProfile();
              },
              child: const CustomText(
                textKey: 'Submit',
                color: AppTheme.primaryColor,fontSize: 16,
              )),
          width15,
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 20),
              Obx(
                () => Center(
                  child: Column(
                    children: [
                      Center(
                        child: InkWell(
                          onTap: () async {
                            auth.profileImagePath.value =
                                await image.getImageFromGallery() ?? '';
                          },
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color.fromARGB(255, 215, 215, 215),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Stack(
                                children: [
                                  auth.profileImagePath.value.isNotEmpty
                                      ? CustomFileImage(
                                          imageUrl: auth.profileImagePath.value,
                                          height: 100,
                                          width: 100,
                                          radius: 50,
                                        )
                                      : auth.userModel.value?.profilePhotoUrl !=
                                              null
                                          ? CustomImage(
                                              height: 100,
                                              width: 100,
                                              radius: 50,
                                              imageUrl: auth.userModel.value
                                                      ?.profilePhotoUrl ??
                                                  '',
                                              isNetwork: true,
                                            )
                                          : const CustomImage(
                                              height: 100,
                                              width: 100,
                                              radius: 50,
                                              imageUrl:
                                                  'assets/images/user.jpeg',
                                            ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                      child: const Padding(
                                        padding: EdgeInsets.all(5.0),
                                        child: Icon(
                                          Iconsax.gallery,
                                          color: Colors.black,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const SizedBox(height: 4),
                      Text(
                        '+91 ${auth.userModel.value?.phoneNo ?? ''}',
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text('Name', style: TextStyle(color: Colors.blueGrey)),
              //  TextField(
              //   controller: auth.name,
              //   decoration: const InputDecoration(
              //     hintText: 'Georgy',
              //     border: UnderlineInputBorder(),
              //   ),
              // ),
              CustomTextField(
                controller: auth.name,
                hintText: 'Georgy',
              ),
              const SizedBox(height: 20),
              const Text('Gender*', style: TextStyle(color: Colors.blueGrey)),
              const SizedBox(height: 10),
              Row(
                children: [
                  genderOption('Male'),
                  const SizedBox(width: 20),
                  genderOption('Female'),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Date of Birth',
                  style: TextStyle(color: Colors.blueGrey)),

              CustomTextField(
                controller: auth.birthDate,
                hintText: '22-09-2024',
                suffixIcon: const Icon(Iconsax.calendar),
                readOnly: true,
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1950),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    auth.birthDate.text =
                        "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
                  }
                },
              ),
              const SizedBox(height: 20),
              const Text('Time of Birth',
                  style: TextStyle(color: Colors.blueGrey)),

              CustomTextField(
                controller: auth.birthTime,
                hintText: 'eg - 12:45',
                suffixIcon: const Icon(Iconsax.clock),
                readOnly: true,
                onTap: () async {
                  TimeOfDay? picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (picked != null) {
                    final hour = picked.hour.toString().padLeft(2, '0');
                    final minute = picked.minute.toString().padLeft(2, '0');
                    auth.birthTime.text = "$hour:$minute:00";
                  }
                },
              ),

              const SizedBox(height: 20),
              const Text('Place of Birth',
                  style: TextStyle(color: Colors.blueGrey)),
              CustomTextField(
                controller: auth.birthPlace,
                hintText: 'Lucknow, Uttar Pradesh, India',
              ),

              const SizedBox(height: 20),
              const Text('Languages', style: TextStyle(color: Colors.blueGrey)),
              const SizedBox(height: 5),
              CustomTextField(
                readOnly: true,
                maxLine: 1,
                suffixIcon: IconButton(
                    onPressed: () {
                      _showMultiSelect(context);
                    },
                    icon: Icon(Iconsax.edit)),
                controller: auth.languageCtrl,
                hintText: 'Hindi , english',
              ),

              height10
            ],
          ),
        ),
      ),
    );
  }

  Widget genderOption(String title) {
    return Row(
      children: [
        Obx(
          () => GestureDetector(
            onTap: () {
              print("gender = ${auth.gender}");
              auth.gender.value = title.toLowerCase();
            },
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black38),
              ),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: auth.gender.value == title.toLowerCase()
                        ? const Color(0xFFF27938)
                        : Colors.transparent,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(color: Colors.black87)),
      ],
    );
  }
}

String _monthName(int month) {
  const months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];
  return months[month - 1];
}
