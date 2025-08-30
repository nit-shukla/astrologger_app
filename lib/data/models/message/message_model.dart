class MessageModel {
  int? id;
  int? bookingId;
  int? bookingSessionRoomId;
  int? bookingSessionRoomDetailId;
  int? senderId;
  int? receiverId;
  String? message;
  String? sentDate;
  String? sentTime;
  String? readAt;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Sender? sender;
  Sender? receiver;

  MessageModel(
      {this.id,
      this.bookingId,
      this.bookingSessionRoomId,
      this.bookingSessionRoomDetailId,
      this.senderId,
      this.receiverId,
      this.message,
      this.sentDate,
      this.sentTime,
      this.readAt,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.sender,
      this.receiver});

  MessageModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingId = json['booking_id'];
    bookingSessionRoomId = json['booking_session_room_id'];
    bookingSessionRoomDetailId = json['booking_session_room_detail_id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    message = json['message'];
    sentDate = json['sent_date'];
    sentTime = json['sent_time'];
    readAt = json['read_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    sender =
        json['sender'] != null ? new Sender.fromJson(json['sender']) : null;
    receiver =
        json['receiver'] != null ? new Sender.fromJson(json['receiver']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['booking_id'] = this.bookingId;
    data['booking_session_room_id'] = this.bookingSessionRoomId;
    data['booking_session_room_detail_id'] = this.bookingSessionRoomDetailId;
    data['sender_id'] = this.senderId;
    data['receiver_id'] = this.receiverId;
    data['message'] = this.message;
    data['sent_date'] = this.sentDate;
    data['sent_time'] = this.sentTime;
    data['read_at'] = this.readAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.sender != null) {
      data['sender'] = this.sender!.toJson();
    }
    if (this.receiver != null) {
      data['receiver'] = this.receiver!.toJson();
    }
    return data;
  }
}

class Sender {
  int? id;
  String? userCode;
  int? roleId;
  String? userType;
  String? name;
  String? email;
  String? phoneNo;
  String? emailVerifiedAt;
  String? otp;
  String? otpTime;
  String? profileUpdateStatus;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Sender(
      {this.id,
      this.userCode,
      this.roleId,
      this.userType,
      this.name,
      this.email,
      this.phoneNo,
      this.emailVerifiedAt,
      this.otp,
      this.otpTime,
      this.profileUpdateStatus,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Sender.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userCode = json['user_code'];
    roleId = json['role_id'];
    userType = json['user_type'];
    name = json['name'];
    email = json['email'];
    phoneNo = json['phone_no'];
    emailVerifiedAt = json['email_verified_at'];
    otp = json['otp'];
    otpTime = json['otp_time'];
    profileUpdateStatus = json['profile_update_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_code'] = this.userCode;
    data['role_id'] = this.roleId;
    data['user_type'] = this.userType;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone_no'] = this.phoneNo;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['otp'] = this.otp;
    data['otp_time'] = this.otpTime;
    data['profile_update_status'] = this.profileUpdateStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}
