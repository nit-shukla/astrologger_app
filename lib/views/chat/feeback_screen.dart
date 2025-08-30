import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/data/common/button/common_btn.dart';
import 'package:astroyoni/data/common/custom_text.dart';


class FeedbackReviewScreen extends StatefulWidget {
  final String astrologerName;
  final String astrologerImage;
  final String totalTime;
  final String astrologerId;
  final String serviceType;

  const FeedbackReviewScreen({
    super.key,
    required this.astrologerName,
    required this.astrologerImage,
    required this.totalTime,
    required this.astrologerId, 
    required this.serviceType,
  });

  @override
  State<FeedbackReviewScreen> createState() => _FeedbackReviewScreenState();
}

class _FeedbackReviewScreenState extends State<FeedbackReviewScreen> {
  final BookingController controller = Get.put(BookingController());
  bool isSubmitted = false;
    final TextEditingController reviewController = TextEditingController();
  

  @override
  void initState() { 
    super.initState();
    reviewController.text = "I really enjoyed my conversation with ${widget.astrologerName}. They were kind, insightful, and very helpful.";  
    controller.rating.value = 0;
  }
  void _showReviewBottomSheet() {

    showModalBottomSheet(
      context: context,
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
                     Expanded(
                      child: CustomText(
                       textKey: "Write a Review How was your experience with ${widget.astrologerName}?",
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
               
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
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                ),
                const SizedBox(height: 20),

                CommonBtn(
                  text: 'Submit the Review',
                  onPressed: () {
                    controller.addReview(
                      astrologerId: widget.astrologerId,
                      rating: controller.rating.value.toString(),
                      review: reviewController.text,
                    );
                    Navigator.pop(context); // close sheet
                    setState(() => isSubmitted = true);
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

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Stack(
        children: [
          // Close button at top right
          Positioned(
            top: 15,
            right: 15,
            child: IconButton(
              icon: const Icon(Icons.close, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // Main content centered
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Astrologer Image
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: NetworkImage(widget.astrologerImage),
                  ),
                  height25,

                   CustomDynamicText(
                    textKey: "${widget.serviceType} Ended",
                    fontSize: 20,
                  ),
                 height20,

                  const CustomText(
                    fontSize: 18,
                    textKey: "Total Duration of Conversation",
                    fontWeight: FontWeight.w400,
                  ),
                  height15,

                  CustomText(
                    textKey: widget.totalTime,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(height: 20),

                  CustomText(
                    textKey: "Rate Your Experience with ${widget.astrologerName}",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                  const SizedBox(height: 10),

                  if (!isSubmitted) ...[
                    // Star rating
                    Obx(() => Column(
                      children: [
                        Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(5, (index) {
                                final filled = index < controller.rating.value;
                                return IconButton(
                                  icon: Icon(
                                    Icons.star,
                                    color: filled
                                        ? Colors.amber
                                        : Colors.grey.shade400,
                                    size: 35,
                                  ),
                                  onPressed: () {
                                    controller.setRaing(index + 1);
                                    // _showReviewBottomSheet();
                                  },
                                );
                              }),
                            ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                            child: CommonBtn(text: 'Write a Review', onPressed: () => _showReviewBottomSheet())),
                      ],
                    )),
                  ] else ...[
                    // Thank You message after submit
                    Obx(() => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (index) {
                            final filled = index < controller.rating.value;
                            return Icon(
                              Icons.star,
                              color: filled
                                  ? Colors.amber
                                  : Colors.grey.shade400,
                              size: 35,
                            );
                          }),
                        )),
                    const SizedBox(height: 12),
                    const Text(
                      "Thank you for rating!",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

}
