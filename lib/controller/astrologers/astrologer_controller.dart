import 'dart:convert';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/api_handler/network_handler.dart';
import 'package:astroyoni/data/common/insufficient_balance_alert.dart';
import 'package:astroyoni/data/common/loading/custom_loading.dart';
import 'package:astroyoni/data/local/remote_urls.dart';
import 'package:astroyoni/data/models/astrologer/get_favorites_model.dart';
import 'package:astroyoni/data/models/astrologer/get_single_Astro.dart';
import 'package:astroyoni/data/models/astrologer_model.dart';
import 'package:astroyoni/data/models/bookings/get_requested_booking_model.dart';

import 'package:astroyoni/data/models/filter%20copy/filter_model.dart';
import 'package:astroyoni/data/models/filter_model.dart';
import 'package:astroyoni/data/models/get_astrologers_model.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:get/get.dart';

class AstrologerController extends GetxController {
  final searchAstroList = GetAstrologersModel().obs;
  final favAstroList = GetFavoritesModel().obs;
  final chatReqList = GetRequestedBookingsModel().obs;
  final callReqList = GetRequestedBookingsModel().obs;
  final videoCallReqList = GetRequestedBookingsModel().obs;

  RxString currentOngoingBookingId = ''.obs;

  final callAstroList = GetAstrologersModel().obs;
  final chatAstroList = GetAstrologersModel().obs;
  final videoAstroList = GetAstrologersModel().obs;
  final Rx<FilterModel> selectedFilter = FilterModel().obs;

  // Update filter method
  void updateFilter(FilterModel newFilter) {
    selectedFilter.value = newFilter;
  }

  final RxMap<String, Set<String>> selectedValues = <String, Set<String>>{
    'Sort by': <String>{},
    'Skill': <String>{},
    'Experties': <String>{},
    'Language': <String>{},
    'Gender': <String>{},
    'Country': <String>{},
  }.obs;

  var selectedSkill = 0.obs;
  RxBool isLoadingForChat = false.obs;
  RxBool isLoadingForCall = false.obs;
  RxBool isLoadingForVideo = false.obs;

  final RxInt currentPageForChat = 1.obs;
  final RxInt lastPageForChat = 1.obs;
  final RxBool isLoadMoreForChat = false.obs;
  final RxList<AstrologerModel> chatAstroListItems = <AstrologerModel>[].obs;

  Future<void> getAstrologersForChat(FilterModel filter,
      {int page = 1, bool isLoadMore = false}) async {
    if (page == 1) {
      isLoadingForChat.value = true;
      chatAstroListItems.clear();
    } else {
      if (page > lastPageForChat.value) {
        isLoadMoreForChat.value = false;
        return;
      }
      isLoadMoreForChat.value = true;
    }

    FilterModel filter = selectedFilter.value;
    isLoadingForChat.value = true;
    if (filter.expertises != null &&
        filter.expertises!.any((e) => e.toString() == '0')) {
      filter = filter.copyWith(expertises: []);
      // Optionally update the Rx variable if you want to keep the cleared filter state globally:
      selectedFilter.value = filter;
    }

    if (filter.expertises != null &&
        filter.expertises!.any((e) => e.toString() == '0')) {
      filter = filter.copyWith(expertises: []);
    }
    try {
      final modifiedFilter = filter.copyWith(serviceType: 'chat');

      final queryParams = buildQueryParams(modifiedFilter);
      final url = "${RemoteUrls.getAstrologers}?$queryParams";

      final res = await NetworkHandler.get(
        endPoint: url,
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final model = GetAstrologersModel.fromJson(data);

        lastPageForChat.value = model.meta?.lastPage ?? 1;
        currentPageForChat.value = page;

        if (isLoadMore) {
          chatAstroListItems.addAll(model.data ?? []);
        } else {
          chatAstroListItems.assignAll(model.data ?? []);
        }
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingForChat.value = false;
    }
  }

  final RxInt currentPageForCall = 1.obs;
  final RxInt lastPageForCall = 1.obs;
  final RxBool isLoadMoreForCall = false.obs;
  final RxList<AstrologerModel> callAstroListItems = <AstrologerModel>[].obs;

  Future<void> getAstrologersForCall(FilterModel filter,
      {int page = 1, bool isLoadMore = false}) async {
    if (page == 1) {
      isLoadingForCall.value = true;
      isLoadMoreForCall.value = false;
      callAstroListItems.clear();
    } else {
      if (page > lastPageForCall.value) {
        isLoadMoreForCall.value = false;
        return;
      }
      isLoadMoreForCall.value = true;
    }

    FilterModel filter = selectedFilter.value;

    if (filter.expertises != null &&
        filter.expertises!.any((e) => e.toString() == '0')) {
      filter = filter.copyWith(expertises: []);
      selectedFilter.value = filter;
    }

    if (filter.expertises != null &&
        filter.expertises!.any((e) => e.toString() == '0')) {
      filter = filter.copyWith(expertises: []);
    }
    try {
      final modifiedFilter = filter.copyWith(serviceType: 'call');

      final queryParams = buildQueryParams(modifiedFilter);
      final url = "${RemoteUrls.getAstrologers}?$queryParams&page=$page";

      final res = await NetworkHandler.get(
        endPoint: url,
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final model = GetAstrologersModel.fromJson(data);
        lastPageForCall.value = model.meta?.lastPage ?? 1;
        currentPageForCall.value = page;
        if (isLoadMore) {
          callAstroListItems.addAll(model.data ?? []);
        } else {
          callAstroListItems.assignAll(model.data ?? []);
        }
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingForCall.value = false;
    }
  }

  final RxInt currentPageForVideo = 1.obs;
  final RxInt lastPageForVideo = 1.obs;
  final RxBool isLoadMoreForVideo = false.obs;
  final RxList<AstrologerModel> videoAstroListItems = <AstrologerModel>[].obs;

  Future<void> getAstrologersForVideo(FilterModel filter,
      {int page = 1, bool isLoadMore = false}) async {
    if (page == 1) {
      isLoadingForVideo.value = true;
      videoAstroListItems.clear();
    } else {
      if (page > lastPageForVideo.value) {
        return;
      }
      isLoadMoreForVideo.value = true;
    }

    FilterModel filter = selectedFilter.value;
    if (filter.expertises != null &&
        filter.expertises!.any((e) => e.toString() == '0')) {
      filter = filter.copyWith(expertises: []);
      selectedFilter.value = filter;
    }

    if (filter.expertises != null &&
        filter.expertises!.any((e) => e.toString() == '0')) {
      filter = filter.copyWith(expertises: []);
    }
    try {
      final modifiedFilter = filter.copyWith(serviceType: 'video');

      final queryParams = buildQueryParams(modifiedFilter);
      final url = "${RemoteUrls.getAstrologers}?$queryParams&page=$page";

      final res = await NetworkHandler.get(
        endPoint: url,
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final model = GetAstrologersModel.fromJson(data);

        lastPageForVideo.value = model.meta?.lastPage ?? 1;
        currentPageForVideo.value = page;

        if (isLoadMore) {
          videoAstroListItems.addAll(model.data ?? []);
        } else {
          videoAstroListItems.assignAll(model.data ?? []);
        }
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingForVideo.value = false;
    }
  }


  RxBool isLoadingSearch = false.obs;

  Future<void> getSearchAstrologers(String name) async {
    isLoadingSearch.value = true;
    try {
      String url = "${RemoteUrls.getAstrologers}?filter[service_type]=chat";
      if (name != null && name != '') {
        url =
            '${RemoteUrls.getAstrologers}?filter[service_type]=chat&filter[name]=$name';
      }
      final res = await NetworkHandler.get(
        endPoint: url,
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        searchAstroList.value = GetAstrologersModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingSearch.value = false;
    }
  }

  RxBool isLoadingSingle = false.obs;
  final singleAstro = GetSingleAstrologerModel().obs;

  Future<void> getAstrologerById(String id) async {
    isLoadingSingle.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint: RemoteUrls.getAstrologerById(id),
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        singleAstro.value = GetSingleAstrologerModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingSingle.value = false;
    }
  }

  RxBool isLoadingFav = false.obs;

  Future<void> getFavoriteAstrologers() async {
    isLoadingFav.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint: RemoteUrls.getFavoriteAstrologers,
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        favAstroList.value = GetFavoritesModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingFav.value = false;
    }
  }

  Future<void> getFavorites() async {
    final res = await NetworkHandler.get(
      endPoint: RemoteUrls.getFavoriteAstrologers,
      isAuthToken: true,
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      favAstroList.value = GetFavoritesModel.fromJson(data);
    }
  }

  Future<void> toggleFavorite(String id) async {
    final body = {"astrologer_id": id};
    showCustomLoading();
    try {
      final res = await NetworkHandler.post(
          endPoint: RemoteUrls.toggleFav, isAuthToken: true, body: body);

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        Utils.showToast(data["message"]);

        getFavorites();
      } else {
        Utils.showToast(data["message"], isSuccess: false);
      }
    } catch (e) {
      rethrow;
    } finally {
      dismissCustomLoading();
    }
  }

  Future<void> addBooking(
      {String? astroId,
      String? serviceType,
      String? servicePriceId,
      AstrologerModel? astro}) async {
    showCustomLoading();

    final body = {
      "astrologer_id": astroId,
      "astrologer_service_price_id": servicePriceId,
      "service_type": serviceType,
    };

    try {
      final res = await NetworkHandler.post(
          endPoint: RemoteUrls.addBooking, isAuthToken: true, body: body);

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        dismissCustomLoading();
        if (serviceType == 'call') {
          callReqList.value.data
              ?.add(SingleRequestBooking(astrologerId: astro?.id));
        } else if (serviceType == 'video') {
          videoCallReqList.value.data
              ?.add(SingleRequestBooking(astrologerId: astro?.id));
        } else {
          chatReqList.value.data
              ?.add(SingleRequestBooking(astrologerId: astro?.id));
        }
        getAllChatReq();
        getAllVideoCallReq();
        getAllCallReq();
      } else {
        dismissCustomLoading();
        if (data['message'] == 'Insufficient balance for at least 1 minute.') {
          showInsufficientBalanceDialog(
              availableBalance: data['client_balance']);
        }
        Utils.showToast(data['message'], isSuccess: false);
      }
    } catch (e) {
      dismissCustomLoading();
      rethrow;
    }
  }

  RxBool isLoadingChat = false.obs;
  Future<void> getAllChatReq() async {
    isLoadingChat.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=chat&filter[status]=pending",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        chatReqList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingChat.value = false;
    }
  }

  RxBool isLoadingCall = false.obs;
  Future<void> getAllCallReq() async {
    isLoadingCall.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=call&filter[status]=pending",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        callReqList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingCall.value = false;
    }
  }

  RxBool isLoadingVCall = false.obs;
  Future<void> getAllVideoCallReq() async {
    isLoadingVCall.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=video&filter[status]=pending",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        videoCallReqList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {
      isLoadingVCall.value = false;
    }
  }

  Future<void> updateBookingStatus(
      {String? id, String status = 'cancelled'}) async {
    showCustomLoading();
    try {
      final res = await NetworkHandler.put(
          endPoint: RemoteUrls.updateBooking(id),
          isAuthToken: true,
          body: {
            "status": status,
          });

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        getAllChatReq();
        getAllCallReq();
        getAllVideoCallReq();
        // Utils.showToast(data['message']);
      } else {
        Utils.showToast(data['message'], isSuccess: false);
      }
    } catch (e) {
      rethrow;
    } finally {
      dismissCustomLoading();
    }
  }

  final filterData = AllFilterModel().obs;
  RxBool isLoadingFilter = false.obs;
  Future<void> getFilterData() async {
    isLoadingFilter.value = true;
    try {
      final response =
          await NetworkHandler.get(endPoint: RemoteUrls.getFilterData);
      final data = json.decode(response.body);
      if (data != null && response.statusCode == 200) {
        isLoadingFilter.value = false;
        filterData.value = AllFilterModel.fromJson(data);

        ;
      } else {
        isLoadingFilter.value = false;
      }
    } catch (e) {
      isLoadingFilter.value = false;
    }
  }

  @override
  void onInit() {
    loadInitialData();
    super.onInit();
  }

  Future<void> loadInitialData() async {
    await getFavoriteAstrologers();
    await getFilterData();
    await getAllChatReq();
    await getAllCallReq();
    await getOngoingAstrologersCall();
    await getOngoingAstrologersChat();
    await getOngoingAstrologersVideo();
    await getAllVideoCallReq();
    await getAstrologersForCall(FilterModel());
  }

//   String buildQueryParams(FilterModel filter) {
//   final Map<String, String> queryMap = {};

//   if (filter.gender != null && filter.gender!.isNotEmpty) {
//     queryMap['filter[gender]'] = filter.gender!.join(',');
//   }

//   if (filter.languages != null && filter.languages!.isNotEmpty) {
//     queryMap['filter[language_id]'] = filter.languages!.join(',');
//   }

//   if (filter.skills != null && filter.skills!.isNotEmpty) {
//     queryMap['filter[astrology_skill_id]'] = filter.skills!.join(',');
//   }

//   if (filter.sortBy != null && filter.sortBy!.isNotEmpty) {
//     queryMap['filter[sort_by]'] = filter.sortBy!.first;
//   }

//   // Optional or fixed values if needed
//   // queryMap['filter[approve_status]'] = '';
//   // queryMap['filter[status]'] = '';
//   // queryMap['filter[availability_status]'] = '';
//   // queryMap['filter[name]'] = '';
//   // queryMap['filter[service_type]'] = 'chat';

//   // Encode and return query string
//   return Uri(queryParameters: queryMap).query;
// }

  String buildQueryParams(FilterModel filter) {
    final List<String> params = [];
    // Include serviceType
    if (filter.serviceType != null && filter.serviceType!.isNotEmpty) {
      params.add('filter[service_type]=${filter.serviceType}');
    }

    if (filter.gender != null && filter.gender!.isNotEmpty) {
      params.add('filter[gender]=${filter.gender!.join(",")}');
    }

    if (filter.languages != null && filter.languages!.isNotEmpty) {
      params.add('filter[language_id]=${filter.languages!.join(",")}');
    }

    if (filter.skills != null && filter.skills!.isNotEmpty) {
      params.add('filter[astrology_skill_id]=${filter.skills!.join(",")}');
    }

    if (filter.sortBy != null && filter.sortBy!.isNotEmpty) {
      params.add('sort_by=${filter.sortBy!.first}');
    }
    if (filter.expertises != null && filter.expertises!.isNotEmpty) {
      params.add('filter[expertises]=${filter.expertises!.first}');
    }

    return params.join("&");
  }

  final ongoingChatList = GetRequestedBookingsModel().obs;
  final ongoingCallList = GetRequestedBookingsModel().obs;
  final ongoingVideoCallList = GetRequestedBookingsModel().obs;

  Future<void> getOngoingAstrologersChat() async {
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=chat&filter[status]=confirmed",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        ongoingChatList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {}
  }

  Future<void> getOngoingAstrologersCall() async {
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=call&filter[status]=confirmed",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        ongoingCallList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {}
  }

  Future<void> getOngoingAstrologersVideo() async {
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=video&filter[status]=confirmed",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        ongoingVideoCallList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e) {
      rethrow;
    } finally {}
  }
}
