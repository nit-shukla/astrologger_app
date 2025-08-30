import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/models/filter_model.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final AstrologerController controller = Get.find();

class FilterBottomSheet extends StatefulWidget {
  final String serviceType;
  const FilterBottomSheet({super.key, required this.serviceType});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  String selectedFilterType = 'Sort by';

  // Map to hold display name → filterKey for "Sort by"
  final Map<String, String> sortByNameFilterKeyMap = {};
  final Map<String, int> expertiseNameIdMap = {};
  final Map<String, int> skillNameIdMap = {};
  final Map<String, int> languageNameIdMap = {};

  // final Map<String, Set<String>> selectedValues = {
  //   'Sort by': {},
  //   'Skill': {},
  //   'Experties': {},
  //   'Language': {},
  //   'Gender': {},
  //   'Country': {},
  // };

  // chane 1

  final Map<String, Set<String>> selectedValues = controller.selectedValues;

  final List<String> filterTypes = [
    'Sort by',
    'Skill',
    'Language',
    'Gender',
    'Country'
  ];

  @override
  void initState() {
    super.initState();
    if (controller.filterData.value.data == null) {
      controller.getFilterData();
    }
  }

  List<String> getOptionsForType(String type) {
    final data = controller.filterData.value.data;
    if (data == null) return [];

    switch (type) {
      case 'Sort by':
        sortByNameFilterKeyMap.clear();
        final list =
            data.sortBy?.where((e) => (e.name ?? '').isNotEmpty).map((e) {
                  sortByNameFilterKeyMap[e.name!] = e.filterKey ?? '';
                  return e.name!;
                }).toList() ??
                [];
        return list;
      case 'Experties':
        expertiseNameIdMap.clear();
        final list =
            data.expertise?.where((e) => (e.name ?? '').isNotEmpty).map((e) {
                  expertiseNameIdMap[e.name!] = e.id!;
                  return e.name!;
                }).toList() ??
                [];
        return list;
      case 'Skill':
        skillNameIdMap.clear();
        final list =
            data.skills?.where((e) => (e.name ?? '').isNotEmpty).map((e) {
                  skillNameIdMap[e.name!] = e.id!;
                  return e.name!;
                }).toList() ??
                [];
        return list;

      case 'Language':
        languageNameIdMap.clear();
        final list =
            data.language?.where((e) => (e.name ?? '').isNotEmpty).map((e) {
                  languageNameIdMap[e.name!] = e.id!;
                  return e.name!;
                }).toList() ??
                [];
        return list;

      case 'Gender':
        return data.gender
                ?.map((e) => e.value ?? '')
                .where((e) => e.isNotEmpty)
                .toList() ??
            [];

      case 'Country':
        return data.country
                ?.map((e) => e.name ?? '')
                .where((e) => e.isNotEmpty)
                .toList() ??
            [];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingFilter.value) {
        return const Center(child: CircularProgressIndicator());
      } else if (controller.filterData.value.data == null) {
        return const Center(child: Text('No filter available'));
      }

      return SizedBox(
        height: MediaQuery.of(context).size.height * 0.88,
        child: Row(
          children: [
            // Left filter categories
            Container(
              margin: const EdgeInsets.only(top: 80),
              width: 112,
              color: AppTheme.primaryColor.withOpacity(0.05),
              child: ListView.builder(
                itemCount: filterTypes.length,
                itemBuilder: (context, index) {
                  final type = filterTypes[index];
                  final isSelected = selectedFilterType == type;
                  return GestureDetector(
                    onTap: () => setState(() => selectedFilterType = type),
                    child: Container(
                      color: isSelected
                          ? AppTheme.primaryColor
                          : Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                          vertical: 16, horizontal: 12),
                      child: CustomText(
                        textKey: type,
                        color:
                            isSelected ? Colors.white : AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Right filter options
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 15, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + Close
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              // Clear local selected values (in your bottom sheet widget)
                              selectedValues
                                  .forEach((key, value) => value.clear());

                              // Clear controller's selected values
                              controller.selectedValues
                                  .forEach((key, value) => value.clear());

                              // Reset controller's selectedFilter to empty
                              controller.selectedFilter.value = FilterModel(
                                sortBy: [],
                                skills: [],
                                languages: [],
                                expertises: [],
                                gender: [],
                                country: [],
                              );

                              // Call API with cleared filter
                              if (widget.serviceType == 'chat') {
                                controller.getAstrologersForChat(
                                    controller.selectedFilter.value);
                              } else if (widget.serviceType == 'video') {
                                controller.getAstrologersForVideo(
                                    controller.selectedFilter.value);
                              } else {
                                controller.getAstrologersForCall(
                                    controller.selectedFilter.value);
                              }

                              // Close bottom sheet
                              Navigator.pop(context);
                            });
                          },
                          child: const CustomText(
                            textKey: "Clear",
                            fontSize: 16,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const CustomText(
                          textKey: "Sort & Filter",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.black,
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: AppTheme.black),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const Divider(),

                    // Options list
                    Expanded(
                      child: ListView(
                        children: getOptionsForType(selectedFilterType)
                            .map(
                              (option) => GestureDetector(
                                // onTap: () {
                                //   setState(() {
                                //     final currentSet =
                                //         selectedValues[selectedFilterType]!;
                                //     if (currentSet.contains(option)) {
                                //       currentSet.remove(option);
                                //     } else {
                                //       currentSet.add(option);
                                //     }
                                //   });
                                // },
                                onTap: () {
                                  setState(() {
                                    final currentSet =
                                        selectedValues[selectedFilterType]!;
                                    if (selectedFilterType == 'Sort by') {
                                      // "Sort by" ke liye single selection
                                      currentSet.clear();
                                      currentSet.add(option);
                                    } else {
                                      // Baaki filters me multiple selection allowed
                                      if (currentSet.contains(option)) {
                                        currentSet.remove(option);
                                      } else {
                                        currentSet.add(option);
                                      }
                                    }
                                  });
                                },

                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  child: Row(
                                    children: [
                                      width5,
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: selectedValues[
                                                        selectedFilterType]!
                                                    .contains(option)
                                                ? AppTheme.primaryColor
                                                : Colors.grey,
                                            width: 2,
                                          ),
                                        ),
                                        child:
                                            selectedValues[selectedFilterType]!
                                                    .contains(option)
                                                ? Center(
                                                    child: Container(
                                                      width: 10,
                                                      height: 10,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: AppTheme
                                                            .primaryColor,
                                                      ),
                                                    ),
                                                  )
                                                : null,
                                      ),
                                      width10,
                                      CustomText(
                                        textKey: option,
                                        fontSize: 14,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),

                    // Apply Button
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          final selectedSortByFilterKeys =
                              selectedValues['Sort by']!
                                  .map((name) => sortByNameFilterKeyMap[name])
                                  .whereType<String>()
                                  .toList();

                          final selectedSkillIds = selectedValues['Skill']!
                              .map((name) => skillNameIdMap[name])
                              .whereType<int>()
                              .map((id) => id.toString())
                              .toList();

                          final selectedLanguageIds =
                              selectedValues['Language']!
                                  .map((name) => languageNameIdMap[name])
                                  .whereType<int>()
                                  .map((id) => id.toString())
                                  .toList();

                          final selectedExpertiseIds =
                              selectedValues['Experties']!
                                  .map((name) => expertiseNameIdMap[name])
                                  .whereType<int>()
                                  .map((id) => id.toString())
                                  .toList();

                          final filter = FilterModel(
                            sortBy: selectedSortByFilterKeys,
                            skills: selectedSkillIds,
                            languages: selectedLanguageIds,
                            expertises: selectedExpertiseIds,
                            gender: selectedValues['Gender']!.toList(),
                            country: selectedValues['Country']!.toList(),
                          );

                          controller.updateFilter(filter);

                          print("Final filter = ${filter.toJson()}");

                          if (widget.serviceType == 'chat') {
                            controller.getAstrologersForChat(filter);
                            controller.getAstrologersForChat(filter);
                          } else if (widget.serviceType == 'video') {
                            controller.getAstrologersForVideo(filter);
                          } else {
                            controller.getAstrologersForCall(filter);
                          }
                          Navigator.pop(context);
                        },
                        child: const CustomText(
                          textKey: "Apply",
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
