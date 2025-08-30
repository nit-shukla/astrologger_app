
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/custom_chip.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageStep extends StatefulWidget {
  final bool isShowTitle;

  const LanguageStep({super.key, this.isShowTitle = true});

  @override
  _LanguageStepState createState() => _LanguageStepState();
}

class _LanguageStepState extends State<LanguageStep> {
  final AuthController auth = Get.find();
   @override
  void initState() {
    auth.getFilterData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Obx(
        (){
          if(auth.isLoadingFilter.value){
            return const Center(child: CircularProgressIndicator());  
          }
          return Padding(
          padding: const EdgeInsets.symmetric(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.isShowTitle)
                const CustomText(
                  textKey: "Select the languages you know",
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.primaryColor,
                ),
              const SizedBox(height: 20),
              Wrap(
                
                spacing: 5,
                runSpacing: 5,
                children: auth.filterData.value.data!.language!.map((lang) {
                  final isSelected = auth.selectedLanguages.contains(lang);
                  return CustomChip(
                    isSelected: isSelected,
                    label: lang.name ?? '',
                    onTap: () {
                        if (isSelected) {
                          auth.selectedLanguages.remove(lang);
                        } else {
                          auth.selectedLanguages.add(lang);
                        }
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        );
        }
      ),
    );
  }
}


