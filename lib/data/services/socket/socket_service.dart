import 'dart:async';
import 'dart:convert';
import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/local/local_data_source.dart';
import 'package:astroyoni/views/chat/chat_message_screen.dart';
import 'package:astroyoni/views/chat/feeback_screen.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:http/http.dart' as http;

class EchoService {
  static WebSocketChannel? _channel;
  static String socketId = '';
  static bool subscribed = false;

  static final AuthController auth = Get.put(AuthController());
  static final AstrologerController astro = Get.put(AstrologerController());
  // ✅ Broadcast stream controller so multiple listeners can listen
  static final StreamController<Map<String, dynamic>> _eventController =
      StreamController.broadcast();

  /// 🔊 Public getter to allow external listening
  static Stream<Map<String, dynamic>> get onEvent => _eventController.stream;

  static Future<void> initialize() async {
    final userId = auth.userModel.value?.userId ?? '';
    final token = await LocalDataSource.getUserToken();

    final uri = Uri.parse(
      'wss://www.astroyoni.com:8081/app/iu97fege9kfarcmrneq4?protocol=7&client=js&version=8.4.0&flash=false',
    );

    _channel = IOWebSocketChannel.connect(uri);

    _channel?.stream.listen(
      (event) async {
        try {
          final jsonEvent = jsonDecode(event);

          _eventController.add(jsonEvent);

          if (jsonEvent['event'] == 'pusher:ping') {
            _channel?.sink.add(jsonEncode({"event": "pusher:pong"}));
          }
          // handle chat complete
          if (jsonEvent['event'] == 'booking.completed') {
            final data = jsonDecode(jsonEvent['data']);
            final astrologerId = data['order']['astrologer_id']; // ✅ works
            final totalMinutes = int.parse(data['order']['total_seconds'] ?? 0);
            final profilePhotoUrl = data['order']['profile_photo_url'] ?? '';
            final serviceType = data['order']['service_type'] ?? '';
            final astrologerName = data['order']['astrologer_name'] ?? '';

            // Step 3: Convert total minutes to duration components
            final hours = totalMinutes ~/ 60; // Get whole hours
            final minutes = totalMinutes % 60; // Get remaining minutes
            final seconds = 0; // Since we start with minutes

            // Step 4: Format as HH:MM:SS
            final formattedTime = [
              hours.toString().padLeft(2, '0'),
              minutes.toString().padLeft(2, '0'),
              seconds.toString().padLeft(2, '0')
            ].join(':');

            // Step 5: Update ongoing chats
            astro.getOngoingAstrologersChat();

            if (Get.currentRoute == '/ChatMessageScreen') {
              Get.off(() => FeedbackReviewScreen(
                  astrologerName: astrologerName ?? '',
                  astrologerImage: profilePhotoUrl ?? '',
                  totalTime: formattedTime,
                  serviceType: serviceType ?? 'Chat',
                  astrologerId: astrologerId.toString()));
            } else {
              Get.to(() => FeedbackReviewScreen(
                  astrologerName: astrologerName ?? '',
                  astrologerImage: profilePhotoUrl ?? '',
                  totalTime: formattedTime,
                  serviceType: serviceType ?? 'Chat',
                  astrologerId: astrologerId.toString()));
            }
          }

          if (jsonEvent['event'] == 'booking.confirmed') {
            astro.getOngoingAstrologersChat();
            final data = jsonDecode(jsonEvent['data']);
            final clientUserId = data['astrologer_user_id'].toString(); // 5
            final bookingId = data['booking']['id'].toString();
            final bookingDate = data['booking']['booking_date'].toString();
            final bookingTime = data['booking']['booking_time'].toString();
            final serviceType = data['booking']['service_type'].toString();

            astro.currentOngoingBookingId.value = bookingId;

            if (serviceType.toLowerCase() == 'chat') {
              if (Get.currentRoute == '/ChatMessageScreen') {
                Get.back();
              }
              Get.to(() => ChatMessageScreen(
                    isFirstTime: true,
                    recieverId: clientUserId,
                    bookingId: bookingId,
                    bookingStartTime: bookingTime,
                    bookingStartDate: bookingDate,
                  ));
            }
          }

          // Handle connection established
          if (jsonEvent['event'] == 'pusher:connection_established') {
            final data = jsonDecode(jsonEvent['data']);
            socketId = data['socket_id'];
            await subscribeToPrivateChannel(token ?? "");
          }

          // Custom handling for private message
          final eventName = jsonEvent['event'];
          if (eventName == 'chat.$userId:PrivateMessageSent') {
            final data = jsonDecode(jsonEvent['data']);
            // You can also broadcast this specific event if needed
          }
        } catch (e) {
          rethrow;
        }
      },
      onError: (error) {},
      onDone: () {
        reconnect();
      },
    );
  }

  static Future<void> reconnect() async {
    subscribed = false;
    socketId = '';
    await Future.delayed(const Duration(seconds: 2));
    await initialize();
  }

  static Future<void> subscribeToPrivateChannel(String token) async {
    final userId = auth.userModel.value?.userId ?? '';
    final channelName = 'private-chat.$userId';

    final response = await http.post(
      Uri.parse('https://www.astroyoni.com/api/broadcasting/auth'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'channel_name': channelName,
        'socket_id': socketId,
      }),
    );

    if (response.statusCode == 200) {
      final authData = jsonDecode(response.body);

      final subscribeMsg = {
        "event": "pusher:subscribe",
        "data": {
          "channel": channelName,
          "auth": authData['auth'],
        }
      };

      _channel?.sink.add(jsonEncode(subscribeMsg));
      subscribed = true;
    } else {
      final data = jsonDecode(response.body);
      auth.unauthenticated(data['message']);
    }
  }

  static void dispose() {
    _channel?.sink.close();
    _eventController.close();
  }
}
