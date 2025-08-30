
import 'package:astroyoni/data/models/message/message_model.dart';

class GetAllMessageModel {
  Messages? messages;
  ReceiverDetails? receiverDetails;

  GetAllMessageModel({this.messages, this.receiverDetails});

  GetAllMessageModel.fromJson(Map<String, dynamic> json) {
    messages = json['messages'] != null
        ? new Messages.fromJson(json['messages'])
        : null;
    receiverDetails = json['receiver_details'] != null
        ? new ReceiverDetails.fromJson(json['receiver_details'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.messages != null) {
      data['messages'] = this.messages!.toJson();
    }
    if (this.receiverDetails != null) {
      data['receiver_details'] = this.receiverDetails!.toJson();
    }
    return data;
  }
}

class Messages {
  int? currentPage;
  List<MessageModel>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Messages(
      {this.currentPage,
      this.data,
      this.firstPageUrl,
      this.from,
      this.lastPage,
      this.lastPageUrl,
      this.links,
      this.nextPageUrl,
      this.path,
      this.perPage,
      this.prevPageUrl,
      this.to,
      this.total});

  Messages.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <MessageModel>[];
      json['data'].forEach((v) {
        data!.add(new MessageModel.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(new Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current_page'] = this.currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = this.firstPageUrl;
    data['from'] = this.from;
    data['last_page'] = this.lastPage;
    data['last_page_url'] = this.lastPageUrl;
    if (this.links != null) {
      data['links'] = this.links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = this.nextPageUrl;
    data['path'] = this.path;
    data['per_page'] = this.perPage;
    data['prev_page_url'] = this.prevPageUrl;
    data['to'] = this.to;
    data['total'] = this.total;
    return data;
  }
}


class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['label'] = this.label;
    data['active'] = this.active;
    return data;
  }
}

class ReceiverDetails {
  int? id;
  int? userId;
  String? registerTokenId;
  String? astrologerCode;
  String? name;
  String? email;
  String? phoneNo;
  String? profilePhotoUrl;
  String? gender;
  String? dob;
  String? deviceType;
  String? approveStatus;
  String? status;
  String? availabilityStatus;
  String? profileUpdateStatus;
  var platformCommissionAmount;
  var averageRating;
  List<ServiceDetails>? serviceDetails;
  String? createdAt;
  String? updatedAt;

  ReceiverDetails(
      {this.id,
      this.userId,
      this.registerTokenId,
      this.astrologerCode,
      this.name,
      this.email,
      this.phoneNo,
      this.profilePhotoUrl,
      this.gender,
      this.dob,
      this.deviceType,
      this.approveStatus,
      this.status,
      this.availabilityStatus,
      this.profileUpdateStatus,
      this.platformCommissionAmount,
      this.averageRating,
      this.serviceDetails,
      this.createdAt,
      this.updatedAt});

  ReceiverDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    registerTokenId = json['register_token_id'];
    astrologerCode = json['astrologer_code'];
    name = json['name'];
    email = json['email'];
    phoneNo = json['phone_no'];
    profilePhotoUrl = json['profile_photo_url'];
    gender = json['gender'];
    dob = json['dob'];
    deviceType = json['device_type'];
    approveStatus = json['approve_status'];
    status = json['status'];
    availabilityStatus = json['availability_status'];
    profileUpdateStatus = json['profile_update_status'];
    platformCommissionAmount = json['platform_commission_amount'];
    averageRating = json['average_rating'];
    if (json['service_details'] != null) {
      serviceDetails = <ServiceDetails>[];
      json['service_details'].forEach((v) {
        serviceDetails!.add(new ServiceDetails.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['register_token_id'] = this.registerTokenId;
    data['astrologer_code'] = this.astrologerCode;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone_no'] = this.phoneNo;
    data['profile_photo_url'] = this.profilePhotoUrl;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['device_type'] = this.deviceType;
    data['approve_status'] = this.approveStatus;
    data['status'] = this.status;
    data['availability_status'] = this.availabilityStatus;
    data['profile_update_status'] = this.profileUpdateStatus;
    data['platform_commission_amount'] = this.platformCommissionAmount;
    data['average_rating'] = this.averageRating;
    if (this.serviceDetails != null) {
      data['service_details'] =
          this.serviceDetails!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class ServiceDetails {
  int? id;
  int? astrologerId;
  String? description;
  String? status;
  List<ServicePrices>? servicePrices;
  List<Expertise>? expertise;
  List<Photos>? photos;
  String? createdAt;
  String? updatedAt;

  ServiceDetails(
      {this.id,
      this.astrologerId,
      this.description,
      this.status,
      this.servicePrices,
      this.expertise,
      this.photos,
      this.createdAt,
      this.updatedAt});

  ServiceDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerId = json['astrologer_id'];
    description = json['description'];
    status = json['status'];
    if (json['service_prices'] != null) {
      servicePrices = <ServicePrices>[];
      json['service_prices'].forEach((v) {
        servicePrices!.add(new ServicePrices.fromJson(v));
      });
    }
    if (json['expertise'] != null) {
      expertise = <Expertise>[];
      json['expertise'].forEach((v) {
        expertise!.add(new Expertise.fromJson(v));
      });
    }
    if (json['photos'] != null) {
      photos = <Photos>[];
      json['photos'].forEach((v) {
        photos!.add(new Photos.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_id'] = this.astrologerId;
    data['description'] = this.description;
    data['status'] = this.status;
    if (this.servicePrices != null) {
      data['service_prices'] =
          this.servicePrices!.map((v) => v.toJson()).toList();
    }
    if (this.expertise != null) {
      data['expertise'] = this.expertise!.map((v) => v.toJson()).toList();
    }
    if (this.photos != null) {
      data['photos'] = this.photos!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class ServicePrices {
  int? id;
  int? astrologerServiceDetailId;
  String? serviceType;
  String? priceType;
  String? priceCalculationType;
  String? price;
  String? availabilityStatus;
  String? status;
  String? createdAt;
  String? updatedAt;

  ServicePrices(
      {this.id,
      this.astrologerServiceDetailId,
      this.serviceType,
      this.priceType,
      this.priceCalculationType,
      this.price,
      this.availabilityStatus,
      this.status,
      this.createdAt,
      this.updatedAt,
});

  ServicePrices.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerServiceDetailId = json['astrologer_service_detail_id'];
    serviceType = json['service_type'];
    priceType = json['price_type'];
    priceCalculationType = json['price_calculation_type'];
    price = json['price'];
    availabilityStatus = json['availability_status'];
    status = json['status'];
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
    data['availability_status'] = this.availabilityStatus;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Expertise {
  int? id;
  int? astrologerServiceDetailId;
  int? expertiseId;
  SingleExpertise? expertise;
  String? createdAt;
  String? updatedAt;

  Expertise(
      {this.id,
      this.astrologerServiceDetailId,
      this.expertiseId,
      this.expertise,
      this.createdAt,
      this.updatedAt});

  Expertise.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerServiceDetailId = json['astrologer_service_detail_id'];
    expertiseId = json['expertise_id'];
    expertise = json['expertise'] != null
        ? new SingleExpertise.fromJson(json['expertise'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_service_detail_id'] = this.astrologerServiceDetailId;
    data['expertise_id'] = this.expertiseId;
    if (this.expertise != null) {
      data['expertise'] = this.expertise!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class SingleExpertise {
  int? id;
  String? name;
  String? description;
  String? createdAt;
  String? updatedAt;

  SingleExpertise(
      {this.id,
      this.name,
      this.description,
      this.createdAt,
      this.updatedAt,
 });

  SingleExpertise.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Photos {
  int? id;
  int? astrologerServiceDetailId;
  String? file;

  Photos({this.id, this.astrologerServiceDetailId, this.file});

  Photos.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerServiceDetailId = json['astrologer_service_detail_id'];
    file = json['file'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_service_detail_id'] = this.astrologerServiceDetailId;
    data['file'] = this.file;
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
  String? placeOfBirth;
  String? dobTime;
  String? profileUpdateStatus;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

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
      this.placeOfBirth,
      this.dobTime,
      this.profileUpdateStatus,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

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
    placeOfBirth = json['place_of_birth'];
    dobTime = json['dob_time'];
    profileUpdateStatus = json['profile_update_status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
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
    data['place_of_birth'] = this.placeOfBirth;
    data['dob_time'] = this.dobTime;
    data['profile_update_status'] = this.profileUpdateStatus;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}
