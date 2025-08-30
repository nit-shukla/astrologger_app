
import 'package:astroyoni/controller/notifications/notification_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  
  NotificationController controller = Get.put(NotificationController());  
  @override
  void initState() {
    super.initState();
    controller.getNotifications();  
  }
  
  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      appBar: const AdditionalAppBar(title: 'Notifications'),
      backgroundColor: Colors.white,
      body: Obx((){
        if(controller.isLoading.value ){
          return const Center(child: CircularProgressIndicator());  
        }else if(controller.notificationlist.value.notifications?.data==null ||  controller.notificationlist.value.notifications!.data!.isEmpty ){
          return const Center(child: Text('No Notifications Found')); 
        }else{
          final notifications =  controller.notificationlist.value.notifications?.data;
          return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications?.length ?? 0, 
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final notification = notifications![index];
          return ListTile(
            leading: const Icon(Icons.notifications, color: Color(0xFFF27938)),
            title: Text(
              notification.data?.title ?? '',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(notification.data?.message ?? ''),
            trailing: Text(
              Utils.timeAgo(DateTime.parse(notification.createdAt ?? '' )),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          );
        },
      );
        }
      })
    );
  }
}
