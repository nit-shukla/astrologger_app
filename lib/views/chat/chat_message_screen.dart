import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/controller/main/main_controller.dart';
import 'package:astroyoni/controller/timer/timer_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/button/common_btn.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/logout_dialog.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/models/message/message_model.dart';
import 'package:astroyoni/data/services/socket/socket_service.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/astrologer/astro_details_screen.dart';
import 'package:astroyoni/views/skeleton/chat_screen_shimmer.dart';
import 'package:astroyoni/views/skeleton/shimmer_app_bar.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ChatMessageScreen extends StatefulWidget {
  final String bookingId;
  final String status;
  final String bookingStartTime;
  final bool isFirstTime;
  final String bookingStartDate;
  final String recieverId;
  const ChatMessageScreen({
    super.key,
    this.status = 'confirmed',
    this.isFirstTime = false,
    required this.bookingStartTime,
    required this.bookingStartDate,
    required this.recieverId,
    required this.bookingId,
  });

  @override
  State<ChatMessageScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatMessageScreen> {
  TextEditingController messageController = TextEditingController();
  ScrollController scrollController = ScrollController();
  BookingController bookingController = Get.put(BookingController());

  late TimerController timerController;
  bool showEmojiPicker = false;
  late StreamSubscription echoSubscription;
  final ImagePicker imagePicker = ImagePicker();
  @override
  void initState() {
    super.initState();

    timerController = Get.put(TimerController());

    bookingController.getAllMessages(receiverId: widget.recieverId).then((_) {
      final startTimeStr = widget.bookingStartTime; // e.g., "04:35:04"
      final bookingDate = widget.bookingStartDate; // e.g., "2025-08-10"
      print("BookingDate = ${bookingDate} time = ${startTimeStr}");

      if (widget.status == "confirmed" &&
          startTimeStr != null &&
          bookingDate != null) {
        final combined = "$bookingDate $startTimeStr";
        final startTime = DateTime.parse(combined).toLocal();
        timerController.startTimer(startTime, isFirstTime: widget.isFirstTime);
      }

      scrollToBottom();
    });
    echoSubscription = EchoService.onEvent.listen((event) {
      final eventName = event['event'];
      final userId = auth.userModel.value?.userId;
      log("data ${event['data']}");
      print("User EventName = $eventName");

      if (eventName == 'new.message') {
        final messageData = jsonDecode(event['data']);
        print("messageDaya = $messageData");
        final newMessage = MessageModel.fromJson(messageData['message']);

        final currentUserId = auth.userModel.value?.userId;
        final senderId = newMessage.senderId;

        print("Received from $senderId | Current user: $currentUserId");

        if (senderId == currentUserId) {
        } else {
          final exists = bookingController.messageList.value.messages?.data
                  ?.any((msg) => msg.id == newMessage.id) ??
              false;

          if (!exists) {
            bookingController.messageList.update((val) {
              val?.messages?.data?.add(newMessage);
            });
            scrollToBottom();
          }
        }
      } else if (eventName == 'typing.message') {
        final data = jsonDecode(event['data']);
        bookingController.handleTypingEvent(data);
      }
    });
  }

  Timer? _typingTimer;

  void onUserTyping(String text) {
    // Cancel any pending calls
    _typingTimer?.cancel();

    // Wait 500ms after last key press before firing API
    _typingTimer = Timer(const Duration(milliseconds: 500), () {
      bookingController.sendTyping(
        receiverId: widget.recieverId,
        senderId: auth.userModel.value?.userId,
        bookingId: widget.bookingId,
        message: text,
      );
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    echoSubscription.cancel();
    super.dispose();
  }

  void sendMessage({String? recId, String? bookId}) {
    if (messageController.text.trim().isEmpty) return;

    bookingController.sendMessage(
      senderId: auth.userModel.value?.userId,
      message: messageController.text,
      receiverId: recId,
      bookingId: bookId,
    );
    messageController.clear();
    scrollToBottom();
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  AuthController auth = Get.find();
   MainController main = Get.put(MainController());

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds % 60)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Obx(() {
          if (bookingController.isLoading.value) {
            return const ShimmerAppBar(); // already a PreferredSizeWidget
          }

          return ChatAppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  textKey: bookingController
                          .messageList?.value.receiverDetails?.name ??
                      "",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                height5,
                Row(
                  children: [
                    const Icon(
                      Icons.timer,
                      color: AppTheme.darkPrimary,
                      size: 18,
                    ),
                    width5,
                    CustomText(
                      textKey: timerController.formattedTime,
                      color: AppTheme.darkPrimary,
                      fontSize: 14,
                    )
                  ],
                )
              ],
            ),
            leading: Padding(
              padding: const EdgeInsets.only(top: 5, bottom: 5, left: 17),
              child: CircleAvatar(
                radius: 12,
                child: CustomNetworkImage(
                  height: 50,
                  width: 50,
                  radius: 25,
                  imageUrl: bookingController
                          .messageList.value.receiverDetails?.profilePhotoUrl ??
                      "",
                ),
              ),
            ),
            action: [
              widget.status == 'completed'
                  ? OutlinedButton(
                      onPressed: () {
                        Get.to(AstrologerDetailsScreen(
                            id: bookingController
                                    .messageList.value.receiverDetails?.id
                                    .toString() ??
                                ''));
                      },
                      style: OutlinedButton.styleFrom(
                        maximumSize: const Size(140, 40),
                        side: const BorderSide(color: Colors.green),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const CustomText(
                        textKey: 'Chat Again',
                        color: Colors.green,
                      ),
                    )
                  : OutlinedButton(
                      onPressed: () async  {
                        
                        showCustomLogoutDialog(
                          title: "Complete Chat",
                          confirmCallback: () async {
                            main.currentIndex.value = 0;
                            Get.back();
                            Get.back();
                            await bookingController.completeBookingStatus(
                                id: widget.bookingId,
                                serviceType: 'chat',

                                chatScreen: true,
                                status: 'completed');
                          },
                          cancelText: "No",
                          confirmText: "Yes",
                          content:
                              "Are you sure you want to complete the chat?",
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(Get.width * 0.26, 40),
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const CustomText(
                        textKey: 'End',
                        color: Colors.red,
                      ),
                    ),
              width15,
            ],
          );
        }),
      ),
      body: Obx(
        () => bookingController.isLoading.value
            ? SizedBox(
                height: Get.height,
                child: ListView.builder(
                  itemCount: 11,
                  itemBuilder: (context, index) {
                    bool isSender = index % 2 == 0;
                    if (index == 10) {
                      return buildSendMessage();
                    }
                    return isSender
                        ? buildSenderMessageShimmer()
                        : buildReceiverMessageShimmer();
                  },
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      itemCount: (bookingController
                                  .messageList.value.messages?.data?.length ??
                              0) +
                          (bookingController.isTyping.value ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (bookingController.isTyping.value &&
                            index ==
                                (bookingController.messageList.value.messages
                                    ?.data?.length)) {
                          scrollToBottom();
                          return _buildTypingIndicator();
                        }
                        final msg = bookingController
                            .messageList.value.messages?.data?[index];
                        final isMe =
                            msg?.senderId == auth.userModel.value?.userId;
                        print(
                            "isMe $isMe sender ${msg?.senderId} user ${auth.userModel.value?.userId} ");

                        return Align(
                          alignment: isMe
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.all(12),
                            constraints: BoxConstraints(
                                maxWidth:
                                    MediaQuery.of(context).size.width * 0.75),
                            decoration: BoxDecoration(
                              color: const Color(0xfffcf3ed),
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(8),
                                topRight: const Radius.circular(8),
                                bottomLeft: Radius.circular(isMe ? 8 : 0),
                                bottomRight: Radius.circular(isMe ? 0 : 8),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.15),
                                  blurRadius: 5,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CustomText(
                                  textKey: msg?.message ?? '',
                                  fontSize: 15,
                                  maxLine: 11000,
                                  color: const Color(0xff674432),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  Utils.getTimeOnly(value: msg?.createdAt) ??
                                      '',
                                  style: const TextStyle(
                                      fontSize: 11, color: Color(0xffbd8c75)),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // if (showEmojiPicker)
                  //     SizedBox(
                  //       height: 300,
                  //       child: EmojiPicker(
                  //         onEmojiSelected: (category, emoji) {
                  //           messageController.text += emoji.emoji;
                  //           messageController.selection = TextSelection.fromPosition(
                  //             TextPosition(offset: messageController.text.length),
                  //           );
                  //         },
                  //         config: const Config(
                  //           // columns: 7,
                  //           // emojiSizeMax: 32,
                  //           // verticalSpacing: 0,
                  //           // horizontalSpacing: 0,
                  //           // initCategory: Category.SMILEYS,
                  //           // bgColor: Color(0xFFF2F2F2),
                  //           // indicatorColor: AppTheme.darkPrimary,
                  //           // iconColor: Colors.grey,
                  //           // iconColorSelected: AppTheme.darkPrimary,
                  //           // backspaceColor: AppTheme.darkPrimary,
                  //           // skinToneDialogBgColor: Colors.white,
                  //           // skinToneIndicatorColor: Colors.grey,
                  //           // enableSkinTones: true,
                  //           // showRecentsTab: true,
                  //           // recentsLimit: 28,
                  //           // noRecentsText: "No Recents",
                  //           // noRecentsStyle: TextStyle(fontSize: 20, color: Colors.black26),
                  //         ),
                  //       ),
                  //     ),
                  widget.status == 'completed'
                      ? const Padding(
                          padding: EdgeInsets.only(),
                          child: RatingBarSection(),
                        )
                      : SafeArea(
                          child: Material(
                            color: Colors.white,
                            elevation: 6,
                            child: Container(
                              margin: const EdgeInsets.all(10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: messageController,
                                      onChanged: onUserTyping,
                                      decoration: InputDecoration(
                                        hintText: 'Type a message...',
                                        hintStyle: const TextStyle(
                                          color: AppTheme.iconColor,
                                        ),
                                        filled: true,
                                        fillColor: Colors.grey.shade50,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 12),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        prefixIcon: IconButton(
                                          icon: const Icon(
                                            Icons.emoji_emotions,
                                            color: AppTheme.iconColor,
                                            size: 25,
                                          ),
                                          onPressed: () {
                                            FocusScope.of(context).unfocus();
                                            setState(() {
                                              showEmojiPicker =
                                                  !showEmojiPicker;
                                            });
                                          },
                                        ),
                                        suffixIcon: IconButton(
                                          icon: const Icon(
                                            Icons.attach_file,
                                            color: AppTheme.iconColor,
                                            size: 25,
                                          ),
                                          onPressed: () =>
                                              showAttachmentSheet(),
                                        ),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                  width15,
                                  GestureDetector(
                                    onTap: () {
                                      sendMessage(
                                        bookId: widget.bookingId,
                                        recId: widget.recieverId,
                                      );
                                    },
                                    child: const CircleAvatar(
                                      radius: 25,
                                      backgroundColor: AppTheme.secondaryColor,
                                      child: Icon(
                                        Icons.send,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                ],
              ),
      ),
    );
  }

  void showAttachmentSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Option',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.camera_alt, size: 35),
                      onPressed: () => pickImage(ImageSource.camera),
                    ),
                    const Text("Camera"),
                  ],
                ),
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.photo_library, size: 35),
                      onPressed: () => pickImage(ImageSource.gallery),
                    ),
                    const Text("Gallery"),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void pickImage(ImageSource source) async {
    final XFile? pickedFile = await imagePicker.pickImage(source: source);

    if (pickedFile != null) {
      print("Picked image path: ${pickedFile.path}");
    }

    Get.back(); // Close bottom sheet
  }
}

class RatingBarSection extends StatefulWidget {
  const RatingBarSection({super.key});

  @override
  State<RatingBarSection> createState() => _RatingBarSectionState();
}

class _RatingBarSectionState extends State<RatingBarSection> {
  final BookingController controller = Get.find<BookingController>();
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      color: Colors.white,
      child: Padding(
        padding:
            const EdgeInsets.only(bottom: 15.0, right: 10, left: 10, top: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Stars
            Row(
              children: List.generate(5, (index) {
                final filled = index < controller.rating.value;
                return IconButton(
                  icon: Icon(
                    filled ? Icons.star : Icons.star,
                    color: filled ? Colors.amber : Colors.grey,
                    size: 35,
                  ),
                  onPressed: () {
                    controller.setRaing(index + 1);
                    showReviewBottomSheet();
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                );
              }),
            ),

            const IconButton(
              icon: Icon(Icons.edit_outlined, size: 32),
              onPressed: showReviewBottomSheet,
              color: AppTheme.iconColor,
            ),
          ],
        ),
      ),
    );
  }
}

void showReviewBottomSheet() {
  final TextEditingController reviewController = TextEditingController();
  final BookingController controller = Get.find<BookingController>();
  showModalBottomSheet(
    context: Get.context!,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      "Write a Review",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "How was your experience with Ashish?",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 16),

              // Review Input
              TextField(
                controller: reviewController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Write your review here...",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              const SizedBox(height: 20),

              CommonBtn(
                text: 'Submit the Review',
                onPressed: () async {
                  await controller.addReview(
                    astrologerId: controller
                        .messageList.value.receiverDetails?.id
                        .toString(),
                    rating: controller.rating.toString(),
                    review: reviewController.text,
                  );
                  Get.back();
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildTypingIndicator() {
  return const Align(
    alignment: Alignment.centerLeft,
    // child: Container(
    //   margin: const EdgeInsets.symmetric(vertical: 6),
    //   padding: const EdgeInsets.all(12),
    //   constraints: BoxConstraints(
    //     maxWidth: MediaQuery.of(Get.context!).size.width * 0.75,
    //   ),
    //   decoration: BoxDecoration(
    //     color: const Color(0xfffcf3ed),
    //     borderRadius: BorderRadius.circular(8),
    //     boxShadow: [
    //       BoxShadow(
    //         color: Colors.grey.withOpacity(0.15),
    //         blurRadius: 5,
    //         offset: const Offset(0, 2),
    //       )
    //     ],
    //   ),
    //   child: Row(
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       // Typing animation dots
    //       _buildDot(delay: 0),
    //       SizedBox(width: 4),
    //       _buildDot(delay: 200),
    //       SizedBox(width: 4),
    //       _buildDot(delay: 400),
    //     ],
    //   ),
    // ),
    child: Padding(
      padding: EdgeInsets.only(bottom: 10.0, top: 10),
      child: CustomText(
        textKey: 'Typing ...',
        color: AppTheme.iconColor,
      ),
    ),
  );
}

Widget _buildDot({required int delay}) {
  return AnimatedContainer(
    duration: const Duration(milliseconds: 500),
    width: 8,
    height: 8,
    decoration: const BoxDecoration(
      color: Color(0xff674432),
      shape: BoxShape.circle,
    ),
    curve: Curves.easeInOut,
    child: DelayAnimation(
      delay: Duration(milliseconds: delay),
      child: const SizedBox(),
    ),
  );
}

class DelayAnimation extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const DelayAnimation({
    required this.child,
    required this.delay,
    Key? key,
  }) : super(key: key);

  @override
  _DelayAnimationState createState() => _DelayAnimationState();
}

class _DelayAnimationState extends State<DelayAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
