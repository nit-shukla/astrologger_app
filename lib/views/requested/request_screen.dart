import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/views/requested/request_chat_screen.dart';
import 'package:astroyoni/views/requested/requested_call_screen.dart';
import 'package:astroyoni/views/requested/requested_vcall_screen.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: const AdditionalAppBar(title: 'Requested'),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
              child: TabBar(
                indicatorColor: AppTheme.primaryColor,
                labelColor: AppTheme.primaryColor,
                unselectedLabelColor: Colors.grey,
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.tab,
                isScrollable: false, // ❗ set to false for full width
                labelStyle: TextStyle(fontWeight: FontWeight.w600),
                tabs: [
                  Tab(text: 'Chat'),
                  Tab(text: 'Call'),
                  Tab(text: 'Video Call'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                    RequestedChatScreen(),
                   RequestedCallScreen(),
                   RequestedVideoCallScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
