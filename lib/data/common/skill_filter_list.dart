import 'dart:math';
import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/local/local_data_source.dart';
import 'package:astroyoni/data/models/filter%20copy/filter_model.dart';
import 'package:astroyoni/utils/skeleton/rect_skeleton.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SkillFilterChips extends StatefulWidget {
  final int? selectedSkillId;
  final ValueChanged<int?> onSelected;
  final VoidCallback? onFilterTap;

  const SkillFilterChips({
    super.key,
    this.selectedSkillId,
    required this.onSelected,
    this.onFilterTap,
  });

  @override
  State<SkillFilterChips> createState() => _SkillFilterChipsState();
}

class _SkillFilterChipsState extends State<SkillFilterChips> {
  late final AstrologerController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<AstrologerController>()
        ? Get.find<AstrologerController>()
        : Get.put(AstrologerController());

    final hasSkills =
        controller.filterData.value.data?.expertise?.isNotEmpty ?? false;
    if (!hasSkills) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.getFilterData();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: widget.onFilterTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: AppTheme.filtercontainercolor,width: 0.5  ),
                    ),
                    child: const Center(
                      child: Row(
                        children: [
                          Icon(Iconsax.setting_4,
                              color: AppTheme.walletchangeColor, size: 16),
                          SizedBox(width: 6),
                          CustomText(
                            textKey: "Filter",
                            color: AppTheme.walletchangeColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w500
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(color: AppTheme.filtercontainercolor),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoadingFilter.value) {
                return RectSkeleton(width: Get.width, height: 35);
              }

              final raw =
                  controller.filterData.value.data?.expertise ?? <Expertise>[];

              final skills = [
                Expertise(id: 0, name: 'All', image: "assets/images/all.svg"),
                ...raw,
              ];

              return ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 2),
                itemCount: skills.length,
                separatorBuilder: (_, __) => const SizedBox(width: 4.87),
                itemBuilder: (_, index) {
                  final skill = skills[index];
                  final bool isAll = skill.id == 0;

                  final isSelected =
                      (isAll && widget.selectedSkillId == null) ||
                          (widget.selectedSkillId != null &&
                              widget.selectedSkillId == skill.id);

                  // Safe icon/color index
                  final safeIndex =
                      min(index, LocalDataSource().expertiseList.length - 1);
                  final chipColor = isSelected ? AppTheme.primaryColor : AppTheme.walletchangeColor;
                  //Colors.black87;
                  final borderColor =
                      isSelected ? Colors.transparent : AppTheme.border;

                  return GestureDetector(
                    onTap: () => widget.onSelected(isAll ? null : skill.id),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 2),
                      decoration: BoxDecoration(
                        // color: isSelected
                        //     ? AppTheme.primaryColor
                        //     : Colors.grey.shade50,

                        border: Border.all(
                          color: isSelected
                               ? AppTheme.primaryColor
                                 : AppTheme.border2
                        ),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Row(
                        children: [
                          CustomImage(
                            color: isSelected ? AppTheme.primaryColor : null,
                            isNetwork: skill.name == 'All' ? false : true,
                            imageUrl: skill.image ?? '',
                            width: 20,
                            height: 20,
                          ),
                          width5,
                          CustomText(
                            textKey: skill.name ?? '',
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: chipColor,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
