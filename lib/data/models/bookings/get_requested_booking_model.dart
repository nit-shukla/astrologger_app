import 'package:astroyoni/data/models/astrologer_model.dart';

class GetRequestedBookingsModel {
  List<SingleRequestBooking>? data;
  SessionTimeDetails? sessionTimeDetails;
  Links? links;
  Meta? meta;

  GetRequestedBookingsModel({this.data, this.links, this.meta});

  GetRequestedBookingsModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SingleRequestBooking>[];
      json['data'].forEach((v) {
        data!.add(new SingleRequestBooking.fromJson(v));
      });
    }
    links = json['links'] != null ? new Links.fromJson(json['links']) : null;
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
    sessionTimeDetails = json['session_time_details'] != null ? new SessionTimeDetails.fromJson(json['session_time_details']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.links != null) {
      data['links'] = this.links!.toJson();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    if(this.data != null) {   
      data['session_time_details'] = this.sessionTimeDetails!.toJson();
    }
    return data;
  }
}

class SingleRequestBooking {
  int? id;
  String? bookingNumber;
  int? astrologerServicePriceId;
  int? astrologerId;
  int? clientId;
  String? serviceType;
  String? bookingDate;
  String? bookingTime;
  String? startTime;
  String? endTime;
  String? platformCommissionPrice;
  String? astrologerPrice;
  String? totalPrice;
  String? status;
  AstrologerModel? astrologer;
  Client? client;
  AstrologerServicePrice? astrologerServicePrice;

  SingleRequestBooking(
      {this.id,
      this.bookingNumber,
      this.astrologerServicePriceId,
      this.astrologerId,
      this.clientId,
      this.serviceType,
      this.bookingDate,
      this.bookingTime,
      this.startTime,
      this.endTime,
      this.platformCommissionPrice,
      this.astrologerPrice,
      this.totalPrice,
      this.status,
      this.astrologer,
      this.client,
      this.astrologerServicePrice});

  SingleRequestBooking.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookingNumber = json['booking_number'];
    astrologerServicePriceId = json['astrologer_service_price_id'];
    astrologerId = json['astrologer_id'];
    clientId = json['client_id'];
    serviceType = json['service_type'];
    bookingDate = json['booking_date'];
    bookingTime = json['booking_time'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    platformCommissionPrice = json['platform_commission_price'];
    astrologerPrice = json['astrologer_price'];
    totalPrice = json['total_price'];
    status = json['status'];
    astrologer = json['astrologer'] != null
        ? new AstrologerModel.fromJson(json['astrologer'])
        : null;
    client =
        json['client'] != null ? new Client.fromJson(json['client']) : null;
    astrologerServicePrice = json['astrologer_service_price'] != null
        ? new AstrologerServicePrice.fromJson(json['astrologer_service_price'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['booking_number'] = this.bookingNumber;
    data['astrologer_service_price_id'] = this.astrologerServicePriceId;
    data['astrologer_id'] = this.astrologerId;
    data['client_id'] = this.clientId;
    data['service_type'] = this.serviceType;
    data['booking_date'] = this.bookingDate;
    data['booking_time'] = this.bookingTime;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['platform_commission_price'] = this.platformCommissionPrice;
    data['astrologer_price'] = this.astrologerPrice;
    data['total_price'] = this.totalPrice;
    data['status'] = this.status;
    if (this.astrologer != null) {
      data['astrologer'] = this.astrologer!.toJson();
    }
    if (this.client != null) {
      data['client'] = this.client!.toJson();
    }
    if (this.astrologerServicePrice != null) {
      data['astrologer_service_price'] = this.astrologerServicePrice!.toJson();
    }
    return data;
  }
}

class Client {
  int? id;
  int? userId;
  String? clientCode;
  String? name;
  String? email;
  String? phoneNo;
  String? profilePhotoUrl;
  String? gender;
  String? dob;
  String? dobTime;
  String? placeOfBirth;
  String? profileUpdateStatus;
  var walletBalance;
  String? createdAt;
  String? updatedAt;

  Client(
      {this.id,
      this.userId,
      this.clientCode,
      this.name,
      this.email,
      this.phoneNo,
      this.profilePhotoUrl,
      this.gender,
      this.dob,
      this.dobTime,
      this.placeOfBirth,
      this.profileUpdateStatus,
      this.walletBalance,
      this.createdAt,
      this.updatedAt});

  Client.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    clientCode = json['client_code'];
    name = json['name'];
    email = json['email'];
    phoneNo = json['phone_no'];
    profilePhotoUrl = json['profile_photo_url'];
    gender = json['gender'];
    dob = json['dob'];
    dobTime = json['dob_time'];
    placeOfBirth = json['place_of_birth'];
    profileUpdateStatus = json['profile_update_status'];
    walletBalance = json['wallet_balance'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['client_code'] = this.clientCode;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone_no'] = this.phoneNo;
    data['profile_photo_url'] = this.profilePhotoUrl;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['dob_time'] = this.dobTime;
    data['place_of_birth'] = this.placeOfBirth;
    data['profile_update_status'] = this.profileUpdateStatus;
    data['wallet_balance'] = this.walletBalance;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class AstrologerServicePrice {
  int? id;
  int? astrologerServiceDetailId;
  String? serviceType;
  String? priceType;
  String? priceCalculationType;
  String? price;
  String? status;
  String? availabilityStatus;
  String? createdAt;
  String? updatedAt;

  AstrologerServicePrice(
      {this.id,
      this.astrologerServiceDetailId,
      this.serviceType,
      this.priceType,
      this.priceCalculationType,
      this.price,
      this.status,
      this.availabilityStatus,
      this.createdAt,
      this.updatedAt});

  AstrologerServicePrice.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerServiceDetailId = json['astrologer_service_detail_id'];
    serviceType = json['service_type'];
    priceType = json['price_type'];
    priceCalculationType = json['price_calculation_type'];
    price = json['price'];
    status = json['status'];
    availabilityStatus = json['availability_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_service_detail_id'] = this.astrologerServiceDetailId;
    data['service_type'] = this.serviceType;
    data['price_type'] = this.priceType;
    data['price_calculation_type'] = this.priceCalculationType;
    data['price'] = this.price;
    data['status'] = this.status;
    data['availability_status'] = this.availabilityStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Links {
  String? first;
  String? last;
  String? prev;
  String? next;

  Links({this.first, this.last, this.prev, this.next});

  Links.fromJson(Map<String, dynamic> json) {
    first = json['first'];
    last = json['last'];
    prev = json['prev'];
    next = json['next'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first'] = this.first;
    data['last'] = this.last;
    data['prev'] = this.prev;
    data['next'] = this.next;
    return data;
  }
}

class Meta {
  int? currentPage;
  int? from;
  int? lastPage;
  List<Links>? links;
  String? path;
  int? perPage;
  int? to;
  int? total;

  Meta(
      {this.currentPage,
      this.from,
      this.lastPage,
      this.links,
      this.path,
      this.perPage,
      this.to,
      this.total});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    from = json['from'];
    lastPage = json['last_page'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(new Links.fromJson(v));
      });
    }
    path = json['path'];
    perPage = json['per_page'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current_page'] = this.currentPage;
    data['from'] = this.from;
    data['last_page'] = this.lastPage;
    if (this.links != null) {
      data['links'] = this.links!.map((v) => v.toJson()).toList();
    }
    data['path'] = this.path;
    data['per_page'] = this.perPage;
    data['to'] = this.to;
    data['total'] = this.total;
    return data;
  }
}


class SessionTimeDetails {
  int? perMinPrice;
  double? perSecPrice;
  String? clientBalance;
  var maxSessionTimeSeconds;
  String? maxSessionTimeFormatted;

  SessionTimeDetails(
      {this.perMinPrice,
      this.perSecPrice,
      this.clientBalance,
      this.maxSessionTimeSeconds,
      this.maxSessionTimeFormatted});

  SessionTimeDetails.fromJson(Map<String, dynamic> json) {
    perMinPrice = json['per_min_price'];
    perSecPrice = json['per_sec_price'];
    clientBalance = json['client_balance'];
    maxSessionTimeSeconds = json['max_session_time_seconds'];
    maxSessionTimeFormatted = json['max_session_time_formatted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['per_min_price'] = this.perMinPrice;
    data['per_sec_price'] = this.perSecPrice;
    data['client_balance'] = this.clientBalance;
    data['max_session_time_seconds'] = this.maxSessionTimeSeconds;
    data['max_session_time_formatted'] = this.maxSessionTimeFormatted;
    return data;
  }
}