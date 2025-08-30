import 'dart:convert';

import 'package:astroyoni/data/api_handler/network_handler.dart';
import 'package:astroyoni/data/local/remote_urls.dart';
import 'package:astroyoni/data/models/notifications/all_notification_model.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController{
   
   final notificationlist = AllNotificationModel().obs;
   RxBool isLoading = false.obs;  
   Future<void> getNotifications() async {
    isLoading.value = true;
     try {
      
      final res = await NetworkHandler.get(endPoint: RemoteUrls.notification, isAuthToken: true);
     final data = jsonDecode(res.body);
     if(res.statusCode == 200){
      isLoading.value = false;
       notificationlist.value = AllNotificationModel.fromJson(data);  
     }else{
      isLoading.value = false;
     }
     }catch(e){
isLoading.value = false;
     }
   }  
     
}