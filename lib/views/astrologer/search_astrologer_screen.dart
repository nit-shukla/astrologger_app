import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/no_data_widget.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SearchAstrologerScreen extends StatefulWidget {
  const SearchAstrologerScreen({super.key});

  @override
  State<SearchAstrologerScreen> createState() => _SearchAstrologerScreenState();
}

class _SearchAstrologerScreenState extends State<SearchAstrologerScreen> {
  final TextEditingController _searchController = TextEditingController();
  final AstrologerController controller = Get.put(AstrologerController());

  @override
  void initState() {
    super.initState();
    controller.getSearchAstrologers('');
  }

  void onSearch(String query) {
    controller.getSearchAstrologers(query.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdditionalAppBar(title: 'Search Astrologer'),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: onSearch,
              decoration: InputDecoration(
                hintText: 'Search by name...',
                prefixIcon:
                    const Icon(Iconsax.search_normal, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Iconsax.close_circle,
                            color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          onSearch('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoadingSearch.value) {
                return ListView.builder(
                    itemCount: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemBuilder: (_, index) => const AstrologerCardSkeleton());
              } else if (controller.searchAstroList.value.data == null ||
                  controller.searchAstroList.value.data!.isEmpty) {
                return const Expanded(
                  child: Center(
                    child: NoDataWidget(
                      title: 'No astrologer found!',
                      subTitle: 'search again',
                      icon: Iconsax.box_remove,
                    ),
                  ),
                );
              }
              return ListView.builder(
                itemCount: controller.searchAstroList.value.data!.length,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (_, index) => AstrologerCard(
                  astro: controller.searchAstroList.value.data![index],
            
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
