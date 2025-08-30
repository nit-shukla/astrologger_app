import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/models/bookings/get_requested_booking_model.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/chat/chat_message_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomHistoryTile extends StatelessWidget {
  final SingleRequestBooking booking;

  const CustomHistoryTile({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    final String userName = booking.astrologer?.name ?? 'Unknown';
    final String userImage = booking.astrologer?.profilePhotoUrl ?? '';
    // final String time =Utils.getTimeOnly(value:booking?.?.toString());
    // final String lastMessage = booking.lastMessage ?? 'No messages yet';

    return InkWell(
      onTap: () {
        if((booking.status == 'confirmed' || booking.status == 'completed') && booking.serviceType == 'chat') {
          Get.to(() => ChatMessageScreen(
          status: booking.status ?? '',
          bookingId: booking.id.toString() ?? '',
          bookingStartDate: booking.bookingDate ?? '',
          bookingStartTime: booking.startTime ?? '',
          recieverId: booking.astrologer?.userId.toString() ?? '',
        ));
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Row(
          children: [
            // Profile Image
            Stack(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: CustomNetworkImage(
                            imageUrl: booking.astrologer?.profilePhotoUrl??
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTav5BgNVwoIKdoQ0NvfDMbTj8snMHAcuNAUg&s',
                            radius: 28,
                          ),
                        ),
                        // Add astrologer image here if needed
                      ),
                      booking.status == 'confirmed' ?
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Colors.green.shade500
                               ,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ) : const SizedBox(height: 0)
                    ],
                  ),

            const SizedBox(width: 12),

            // Name, Last Message, and Time
            Expanded(
              child: Column( 
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Name and Time
                  Row(
                    children: [
                      Expanded(
                        child: CustomText(
                          textKey: userName.length > 12 ? "${userName.substring(0, 11)}..." : "$userName    ",
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                     
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Last message preview
                  CustomDynamicText(
                    textKey: booking.status ?? '',
                    fontSize: 13,
                    maxLine: 1,
                    fontWeight: FontWeight.w500,
                    color: _getStatusColor(booking.status),
                  ),
                ],
              ),
            ),
             Column(
               crossAxisAlignment: CrossAxisAlignment.end   ,
               children: [
                 CustomText(
                            textKey: Utils.formatDOB(booking.bookingDate??'')?? '',
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                  CustomText(
                            textKey: booking.bookingTime ?? '',
                            fontSize: 11,
                            color: Colors.grey,
                          ),          
               ],
             ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      case 'confirmed':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      default:
        return Colors.grey.shade600;
    }
  }
}
