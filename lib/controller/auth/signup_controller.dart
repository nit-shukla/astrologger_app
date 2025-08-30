import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/data/api_handler/network_handler.dart';
import 'package:astroyoni/data/common/loading/custom_loading.dart';
import 'package:astroyoni/data/local/local_data_source.dart';
import 'package:astroyoni/data/local/remote_urls.dart';
import 'package:astroyoni/data/models/astrologer/get_favorites_model.dart';
import 'package:astroyoni/data/models/auth_res_model.dart';
import 'package:astroyoni/data/models/banner/banner_mode.dart';
import 'package:astroyoni/data/models/bookings/get_requested_booking_model.dart';
import 'package:astroyoni/data/models/filter%20copy/filter_model.dart';
import 'package:astroyoni/data/models/get_astrologers_model.dart';
import 'package:astroyoni/data/models/profile/user_profile_model.dart';
import 'package:astroyoni/data/models/user/user_details_model.dart';
import 'package:astroyoni/data/models/user_model.dart';
import 'package:astroyoni/data/services/socket/socket_service.dart';
import 'package:astroyoni/data/services/zego/audio/audio_call_controller.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/enter_deatils_screen.dart';
import 'package:astroyoni/views/intro_screen.dart';
import 'package:astroyoni/views/main/main_screen.dart';
import 'package:astroyoni/views/otp_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class AuthController extends GetxController {
  AstrologerController controller = Get.put(AstrologerController());
  AudioCallController callServiceController = Get.put(AudioCallController());
  final formKeyName = GlobalKey<FormState>();
  final formKeyPlace = GlobalKey<FormState>();
  var phoneNumber = ''.obs;
  var otpCode = ''.obs;
  final RxBool isLogin = false.obs;

  final RxList<FilterLanguage> selectedLanguages = <FilterLanguage>[].obs;

  void updateLanguageSelection(List<FilterLanguage> selected) {
    selectedLanguages.value = selected;
    languageCtrl.text = selected.join(', ');
  }

  Future<String?> getFcmToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      log('FCM Token: $token');
      return token;
    } catch (e) {
      log('Error getting FCM token: $e');
      return null;
    }
  }

  bool isNotLoggedIn() {
    if (isLogin.value == false) {
      Get.offAll(() => const IntroScreen());
      return true;
    }
    return false;
  }

  void setIsLoginTrue() {
    isLogin.value = true;
  }

  var gender = ''.obs;
  Rxn<UserModel> userModel = Rxn<UserModel>();
  RxString wallet = '0'.obs;
  var placeOfBirth = ''.obs;
  var languages = <String>[].obs;

  var exactTimeUnknown = false.obs;
  var profileImagePath = ''.obs;
  final name = TextEditingController();
  final birthDate = TextEditingController();
  final birthTime = TextEditingController();
  final birthPlace = TextEditingController();
  final email = TextEditingController();
  final languageCtrl = TextEditingController();

  void initUserData() {
    name.text = userModel.value?.name ?? '';
    gender.value = userModel.value?.gender ?? '';
    birthDate.text = userModel.value?.dob ?? '';
    email.text = userModel.value?.email ?? '';
    birthTime.text = userModel.value?.dobTime ?? '';
    birthPlace.text = userModel.value?.placeOfBath ?? '';
    languageCtrl.text = userModel.value!.languages!
        .map((e) => e.language?.name ?? '')
        .join(', ');
  }

  var isLoading = false.obs;
  var token = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  Future<bool> isLoggedIn() async {
    final token = await LocalDataSource.getUserToken();
    if (token != null) {
      isLogin.value = true;
      return true;
    }
    return false;
  }

  Future<void> sendOtp() async {
    showCustomLoading();
    try {
      final response = await NetworkHandler.post(
        endPoint: RemoteUrls.sendOtp,
        body: {
          'phone_no': phoneNumber.value,
        },
      );

      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        dismissCustomLoading();
        final message = data['message'] ?? '';
        otpCode.value = message;
        // Utils.showToast(message);
        Get.to(() => OtpScreen());
      } else {
        dismissCustomLoading();
        final error = data['message'] ?? 'Failed to send OTP';
        Utils.showToast(error, isSuccess: false);
      }
    } catch (e) {
      dismissCustomLoading();
      Utils.showErrorToast();
    }
  }

  Future<void> verifyOtp(String otp) async {
    try {
      showCustomLoading();
      final fcmToken = await getFcmToken();
      final response = await NetworkHandler.post(
        endPoint: RemoteUrls.verifyOtp,
        body: {
          'phone_no': phoneNumber.value,
          'otp': otp,
          'firebase_token': fcmToken,
        },
      );

      final Map<String, dynamic> data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        dismissCustomLoading();
        // Utils.showToast(data['message'] ?? 'OTP verified successfully');
        final res = AuthResModel.fromJson(data);
        if (res.user != null) {
          await saveUser(res.user!);
        }
        if (res.token != null) {
          await LocalDataSource.saveUserToken(token: res.token!);
        }

        final profileStatus = res.user?.profileUpdateStatus;
        final id = res.user?.clientId.toString();
        getProfile(id: id);
        if (profileStatus == 'complete') {
          isLogin.value = true;
          Get.offAll(() => MainScreen());
        } else if (profileStatus == 'pending') {
          Get.to(() => const EnterDetailsPage());
        } else {
          Get.offAll(() => MainScreen());
        }
      } else {
        dismissCustomLoading();
        Utils.showToast(data['message'] ?? 'OTP verification failed',
            isSuccess: false);
      }
    } catch (e) {
      dismissCustomLoading();
      Utils.showErrorToast();
    }
  }

  Future<void> updateProfile({bool isFirst = false}) async {
    if (isFirst && selectedLanguages.isEmpty) {
      Utils.showToast("Please select at least one langauge", isSuccess: false);
      return;
    }
    try {
      showCustomLoading();

      final uri = Uri.parse(RemoteUrls.profileUpdate(
          userModel.value?.clientId ?? userModel.value?.id));
      final request = http.MultipartRequest('POST', uri);
      final token = await LocalDataSource.getUserToken();
      request.headers['Authorization'] = 'Bearer $token';

      request.fields['_method'] = 'put';
      request.fields['name'] = name.text;
      request.fields['gender'] = gender.value.toLowerCase();
      
      if(isFirst){
        if(exactTimeUnknown.value){
          request.fields['dob_time'] = "12:00:00";
        }
      }else{
        request.fields['dob_time'] = birthTime.text;
      }

      request.fields['dob'] = birthDate.text;
      request.fields['place_of_birth'] = birthPlace.text;
      request.fields['profile_update_status'] = 'complete';

      if (!isFirst) {
        if (profileImagePath.value.isNotEmpty) {
          request.files.add(await http.MultipartFile.fromPath(
            'new_profile_photo',
            File(profileImagePath.value).path,
          ));
        }
      }

      for (int i = 0; i < selectedLanguages.length; i++) {
        request.fields['languages[$i]'] = selectedLanguages[i].id.toString();
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        dismissCustomLoading();
        final mainData = UserProfileModel.fromJson(data);

        saveUser(mainData.data!);
        if (isFirst) {
          isLogin.value = true;
          getProfile();
          Get.offAll(() => MainScreen());
        } else {
          Get.back();
        }
        if (!isFirst) {
          Utils.showToast(data['message']);
        }
      } else {
        dismissCustomLoading();

        final message = data['message'];

        if (message is String) {
          Utils.showToast(message, isSuccess: false);
        } else if (message is Map) {
          final errorText = message.entries.map((entry) {
            final field = entry.key;
            final errors = entry.value;
            if (errors is List && errors.isNotEmpty) {
              return '${field}: ${errors.first}';
            }
            return '$field: Invalid';
          }).join('\n');

          Utils.showToast(errorText, isSuccess: false);
        } else {
          Utils.showToast('Unexpected error occurred.', isSuccess: false);
        }
      }
    } catch (e) {
      Utils.showErrorToast();
      dismissCustomLoading();
    }
  }

  void clear() {
    isLogin.value = false;
    userModel.value = null;
    wallet.value = '0';
    token.value = '';
    gender.value = '';
    placeOfBirth.value = '';
    languages.clear();
    name.clear();
    controller.chatAstroList.value = GetAstrologersModel();
    controller.callAstroList.value = GetAstrologersModel();
    controller.videoAstroList.value = GetAstrologersModel();
    controller.favAstroList.value = GetFavoritesModel();
    controller.callReqList.value = GetRequestedBookingsModel();
    controller.chatReqList.value = GetRequestedBookingsModel();
    controller.videoCallReqList.value = GetRequestedBookingsModel();
    controller.selectedSkill.value = 0;
    birthDate.clear();
    birthTime.clear();
    birthPlace.clear();
    languageCtrl.clear();
    selectedLanguages.clear();
    profileImagePath.value = '';
    exactTimeUnknown.value = false;
    LocalDataSource.clearUserData();
  }

  void toggleLanguage(String lang) {
    if (languages.contains(lang)) {
      languages.remove(lang);
    } else {
      languages.add(lang);
    }
  }

  Future<void> saveUser(UserModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String userJson = jsonEncode(user.toJson());
      await prefs.setString('userModel', userJson);
      userModel.value = user;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> isAlreadyLoggedIn() async {
    loadUser();
    getProfile();
    String? token = await LocalDataSource.getUserToken();

    if (token != '' && token != null) {
      isLogin.value = true;

      if (userModel.value?.profileUpdateStatus == 'pending') {
        Timer(const Duration(seconds: 2), () {
          Get.offAll(() => const EnterDetailsPage());
        });
      } else if (userModel.value?.profileUpdateStatus == 'completed') {
        callServiceController.initZego();
        Timer(const Duration(seconds: 2), () {
          Get.offAll(() => MainScreen());
        });
      } else {
        Timer(const Duration(seconds: 2), () {
          Get.offAll(() => MainScreen());
        });
      }
    } else {
      Timer(const Duration(seconds: 2), () {
        Get.offAll(() => const IntroScreen());
      });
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
      } else {
        isLoadingFilter.value = false;
      }
    } catch (e) {
      isLoadingFilter.value = false;
    }
  }

  final bannerData = BannersModel().obs;
  RxBool isLoadingBanner = false.obs;
  Future<void> getBannerData() async {
    isLoadingBanner.value = true;
    try {
      final response =
          await NetworkHandler.get(endPoint: RemoteUrls.getBannerData);
      final data = json.decode(response.body);
      if (data != null && response.statusCode == 200) {
        isLoadingBanner.value = false;
        bannerData.value = BannersModel.fromJson(data);
      } else {
        isLoadingBanner.value = false;
      }
    } catch (e) {
      isLoadingBanner.value = false;
    }
  }

  Future<void> getProfile({String? id}) async {
    String url =
        RemoteUrls.getProfile(userModel.value?.clientId ?? userModel.value?.id);

    if (id != null) {
      url = RemoteUrls.getProfile(id);
    }

    try {
      final response = await NetworkHandler.get(
        endPoint: url,
        isAuthToken: true,
      );

      final data = json.decode(response.body);

      if (data != null && response.statusCode == 200) {
        final res = GetDetailsModel.fromJson(data);
        saveUser(res.data!);
      } else {
        unauthenticated(data['message']);
      }
    } catch (e) {
      rethrow;
    }
  }

  void unauthenticated(String? message) async {
    if (message != null && message == 'Unauthenticated.') {
      clear();
      await LocalDataSource.clearUserData();
      if (Get.isDialogOpen != true && Get.isSnackbarOpen != true) {
        if (Get.currentRoute != '/MobileInputScreen' &&
            Get.currentRoute != '/IntroScreen' &&
            Get.currentRoute != '/IntroScreen' &&
            Get.currentRoute != '/splash') {
          Get.offAll(() => const IntroScreen());
        }
      }
    }
  }

  Future<void> deleteAccount() async {
    showCustomLoading();
    try {
      final response = await NetworkHandler.post(
          endPoint: RemoteUrls.dltAccount, body: {}, isAuthToken: true);
      final data = json.decode(response.body);
      if (response.statusCode == 200) {
        EchoService.dispose();
        ZegoUIKitPrebuiltCallInvitationService().uninit();
        dismissCustomLoading();
        Utils.showToast(data['message'] ?? 'Account Deleted', isSuccess: true);
        clear();
        LocalDataSource.clearUserData();
        Get.offAll(() => const IntroScreen());
      } else {
        dismissCustomLoading();
        Utils.showToast(data['message'] ?? '', isSuccess: true);
        clear();
        LocalDataSource.clearUserData();
        Get.offAll(() => const IntroScreen());
      }
    } catch (e) {
      dismissCustomLoading();
    }
  }

  Future<void> logout() async {
    try {
      showCustomLoading();
      final response = await NetworkHandler.post(
          endPoint: RemoteUrls.logout, body: {}, isAuthToken: true);
      final data = json.decode(response.body);
      if (response.statusCode == 200) {
        ZegoUIKitPrebuiltCallInvitationService().uninit();
        EchoService.dispose();
        dismissCustomLoading();
        clear();

        LocalDataSource.clearUserData();
        Get.offAll(() => const IntroScreen());
      } else {
        dismissCustomLoading();
        Utils.showToast(data['message'] ?? 'Logged Out', isSuccess: true);
        clear();
        LocalDataSource.clearUserData();
        Get.offAll(() => const IntroScreen());
      }
    } catch (e) {
      dismissCustomLoading();
    }
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? userBalance = prefs.getString('balance');
    String? userJson = prefs.getString('userModel');
    wallet.value = userBalance ?? '0';
    if (userJson != null) {
      Map<String, dynamic> userMap = jsonDecode(userJson);
      userModel.value = UserModel.fromJson(userMap);
    }
  }
}
