import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class TimerController extends GetxController {
  final Rx<Duration> elapsed = Duration.zero.obs;
  Timer? _timer;

  DateTime? _serverStartTime;
  DateTime? _deviceStartTime;

  /// Fetch server UTC time
  Future<DateTime> fetchServerTime() async {
    try {
      final response = await http.get(Uri.parse("http://worldtimeapi.org/api/timezone/Etc/UTC"));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String datetime = data['utc_datetime'];
        return DateTime.parse(datetime).toUtc();
      } else {
        throw Exception('Failed to fetch server time');
      }
    } catch (e) {
      // fallback: device UTC time
      return DateTime.now().toUtc();
    }
  }

  /// Start timer using server time
  Future<void> startTimer(DateTime bookingStartTime, {bool isFirstTime = false}) async {
    stopTimer(); // cleanup old timer

    final serverNow = await fetchServerTime();
    final deviceNow = DateTime.now().toUtc();

    // Offset between server and device
    final offset = serverNow.difference(deviceNow);

    _serverStartTime = bookingStartTime.toUtc();
    _deviceStartTime = deviceNow;

    if (isFirstTime) {
      elapsed.value = Duration.zero; // first time, start from 0
    } else {
      // calculate initial elapsed based on server time
      final nowServer = deviceNow.add(offset);
      final diff = nowServer.difference(_serverStartTime!);
      elapsed.value = diff.isNegative ? Duration.zero : diff;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final nowDevice = DateTime.now().toUtc();
      final nowServer = nowDevice.add(offset);

      if (isFirstTime) {
        // increment manually from 0
        elapsed.value += const Duration(seconds: 1);
      } else {
        // calculate based on bookingStartTime
        final diff = nowServer.difference(_serverStartTime!);
        elapsed.value = diff.isNegative ? Duration.zero : diff;
      }
    });
  }

  String get formattedTime {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = elapsed.value.inHours;
    final minutes = elapsed.value.inMinutes % 60;
    final seconds = elapsed.value.inSeconds % 60;

    if (hours > 0) {
      return "${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
    } else {
      return "${twoDigits(minutes)}:${twoDigits(seconds)}";
    }
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void onClose() {
    stopTimer();
    super.onClose();
  }
}
