import 'dart:convert';
import 'dart:developer';

import 'package:astroyoni/data/api_handler/network_handler.dart';
import 'package:astroyoni/data/common/loading/custom_loading.dart';
import 'package:astroyoni/data/local/remote_urls.dart';
import 'package:astroyoni/data/models/bookings/get_requested_booking_model.dart';
import 'package:astroyoni/data/models/message/all_message_model.dart';
import 'package:astroyoni/data/models/message/message_model.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final chatReqList = GetRequestedBookingsModel().obs;
  final callReqList = GetRequestedBookingsModel().obs;
  final videoCallReqList = GetRequestedBookingsModel().obs;
  late TabController tabController;
  final selectedStatus = "Confirmed".obs;
  RxInt rating = 0.obs;

  void setRaing(val) {
    rating.value = val;
  }

  RxBool isTyping = false.obs;
  RxString typingUserId = ''.obs;

  // Add this method to handle typing events
  void handleTypingEvent(Map<String, dynamic> data) {
    try {
      final details = data['details'];
      final actualSenderId = details['sender_id'].toString();

      isTyping.value = true;
      typingUserId.value = actualSenderId;

      Future.delayed(const Duration(seconds: 3), () {
        if (isTyping.value) {
          isTyping.value = false;
        }
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateBookingStatus({
    String? id,
    String status = 'cancelled',
    String serviceType = 'chat',
    SingleRequestBooking? booking,
  }) async {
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
        // if(status == 'confirmed' && serviceType == 'call' ){
        //    callServiceController.sendAudioCall(booking?.client?.clientCode ?? '', booking?.client?.name ?? '');
        // }
        // if(status == 'confirmed' && serviceType == 'video' ){
        //    callServiceController.sendVideoCall(booking?.client?.clientCode ?? '', booking?.client?.name ?? '');
        // }
        if (status == 'confirmed') {
          selectedStatus.value = 'confirmed';
        }
        getAllChatReq();
        getAllCallReq();
        getAllVideoCallReq();
        Utils.showToast(data['message']);
      } else {
        Utils.showToast(data['message'], isSuccess: false);
      }
    } catch (e) {
      rethrow;
    } finally {
      dismissCustomLoading();
    }
  }

  Future<void> completeBookingStatus({
    String? id,
    String status = 'completed',
    String serviceType = 'chat',
    bool chatScreen = false,
    SingleRequestBooking? booking,
  }) async {

    try {
      final res = await NetworkHandler.put(
          endPoint: RemoteUrls.updateBooking(id),
          isAuthToken: true,
          body: {
            "status": status,
          });

      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        selectedStatus.value = 'completed';
        getAllChatReq();
        getAllCallReq();
        getAllVideoCallReq();
      } else {

        Utils.showToast(data['message'], isSuccess: false);
      }
    } catch (e) {

      rethrow;
    }
  }

  RxBool isLoadingChat = false.obs;
  Future<void> getAllChatReq() async {
    isLoadingChat.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint:
            "${RemoteUrls.addBooking}?filter[service_type]=chat", //&filter[status]=$selectedStatus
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
        endPoint: "${RemoteUrls.addBooking}?filter[service_type]=call",
        isAuthToken: true,
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        callReqList.value = GetRequestedBookingsModel.fromJson(data);
      } else {}
    } catch (e, st) {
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
        endPoint: "${RemoteUrls.addBooking}?filter[service_type]=video",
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

  Future<void> sendMessage({
    String? receiverId,
    int? senderId,
    String? bookingId,
    String? message,
  }) async {
    final msg = MessageModel(
      senderId: senderId,
      message: message,
      createdAt: DateTime.now().toIso8601String(),
    );

    messageList.update((val) {
      val?.messages?.data?.add(msg);
    });

    final body = {
      "receiver_id": receiverId,
      "message": message,
      "booking_id": bookingId,
    };
    try {
      final res = await NetworkHandler.post(
        endPoint: RemoteUrls.chatMessage,
        body: body,
        isAuthToken: true,
      );
      final data = jsonDecode(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
      } else {}
    } catch (e) {
      rethrow;
    }
  }

  Future<void> sendTyping({
    String? receiverId,
    int? senderId,
    String? bookingId,
    String? message,
  }) async {
    final body = {
      "receiver_id": receiverId,
      "booking_id": bookingId,
    };
    try {
      final res = await NetworkHandler.post(
        endPoint: RemoteUrls.sendTyping,
        body: body,
        isAuthToken: true,
      );
      final data = jsonDecode(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
      } else {}
    } catch (e) {
      rethrow;
    }
  }

  final messageList = GetAllMessageModel().obs;
  RxBool isLoading = false.obs;
  Future<void> getAllMessages({
    String? receiverId,
  }) async {
    isLoading.value = true;
    try {
      final res = await NetworkHandler.get(
        endPoint: RemoteUrls.getMessages(receiverId),
        isAuthToken: true,
      );

      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        isLoading.value = false;
        messageList.value = GetAllMessageModel.fromJson(data);
      } else {
        isLoading.value = false;
      }
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> addReview({
    String? astrologerId,
    String? review,
    String? rating,
  }) async {
    final body = {
      "ratting": rating,
      "review": review,
      "astrologer_id": astrologerId
    };
    showCustomLoading();
    try {
      final res = await NetworkHandler.post(
        endPoint: RemoteUrls.reviews,
        body: body,
        isAuthToken: true,
      );
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 || res.statusCode == 201) {
        Utils.showToast(data['message']);
      } else {
        Utils.showToast(data['message'], isSuccess: false);
      }
    } catch (e) {
      Utils.showErrorToast();
    } finally {
      dismissCustomLoading();
    }
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
