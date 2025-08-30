class AstrologerModel {
  int? id;
  int? userId;
  String? registerTokenId;
  String? astrologerCode;
  String? name;
  String? profilePhotoUrl;
  String? gender;
  String? dob;
  String? deviceType;
  String? approveStatus;
  String? status;
  String? availabilityStatus;
  String? profileUpdateStatus;
  int? platformCommissionAmount;
  var averageRating;
  var totalClient;
  int ?experienceYear;
  List<Skills>? skills;
  List<Languages>? languages;
  List<Reviews>? reviews;
  List<ServiceDetails>? serviceDetails;
  String? createdAt;
  String? updatedAt;

  AstrologerModel(
      {this.id,
      this.userId,
      this.totalClient,
      this.registerTokenId,
      this.astrologerCode,
      this.name,
      this.experienceYear,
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
      this.skills,
      this.languages,
      this.reviews,
      this.serviceDetails,
      this.createdAt,
      this.updatedAt});

  AstrologerModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    registerTokenId = json['register_token_id'];
    astrologerCode = json['astrologer_code'];
    name = json['name'];
    profilePhotoUrl = json['profile_photo_url'];
    gender = json['gender'];
    dob = json['dob'];
    totalClient = json['total_client'] ?? 0;
    deviceType = json['device_type'];
    approveStatus = json['approve_status'];
    status = json['status'];
    experienceYear = json['experience_year']; 
    availabilityStatus = json['availability_status'];
    profileUpdateStatus = json['profile_update_status'];
    platformCommissionAmount = json['platform_commission_amount'];
    averageRating = json['average_rating'];
    if (json['skills'] != null) {
      skills = <Skills>[];
      json['skills'].forEach((v) {
        skills!.add(new Skills.fromJson(v));
      });
    }
    if (json['languages'] != null) {
      languages = <Languages>[];
      json['languages'].forEach((v) {
        languages!.add(new Languages.fromJson(v));
      });
    }
    if (json['reviews'] != null) {
      reviews = <Reviews>[];
      json['reviews'].forEach((v) {
        reviews!.add(new Reviews.fromJson(v));
      });
    }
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
    data['profile_photo_url'] = this.profilePhotoUrl;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['experience_year'] = this.experienceYear;
    data['device_type'] = this.deviceType;
    data['approve_status'] = this.approveStatus;
    data['status'] = this.status;
    data['total_client'] = this.totalClient;
    data['availability_status'] = this.availabilityStatus;
    data['profile_update_status'] = this.profileUpdateStatus;
    data['platform_commission_amount'] = this.platformCommissionAmount;
    data['average_rating'] = this.averageRating;
    if (this.skills != null) {
      data['skills'] = this.skills!.map((v) => v.toJson()).toList();
    }
    if (this.languages != null) {
      data['languages'] = this.languages!.map((v) => v.toJson()).toList();
    }
    if (this.reviews != null) {
      data['reviews'] = this.reviews!.map((v) => v.toJson()).toList();
    }
    if (this.serviceDetails != null) {
      data['service_details'] =
          this.serviceDetails!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Skills {
  int? id;
  int? astrologerId;
  int? astrologySkillId;
  AstrologySkill? astrologySkill;
  String? createdAt;
  String? updatedAt;

  Skills(
      {this.id,
      this.astrologerId,
      this.astrologySkillId,
      this.astrologySkill,
      this.createdAt,
      this.updatedAt});

  Skills.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerId = json['astrologer_id'];
    astrologySkillId = json['astrology_skill_id'];
    astrologySkill = json['astrology_skill'] != null
        ? new AstrologySkill.fromJson(json['astrology_skill'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_id'] = this.astrologerId;
    data['astrology_skill_id'] = this.astrologySkillId;
    if (this.astrologySkill != null) {
      data['astrology_skill'] = this.astrologySkill!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class AstrologySkill {
  int? id;
  String? name;
  String? description;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;

  AstrologySkill(
      {this.id,
      this.name,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  AstrologySkill.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class Languages {
  int? id;
  int? astrologerId;
  int? languageId;
  Language? language;
  String? createdAt;
  String? updatedAt;

  Languages(
      {this.id,
      this.astrologerId,
      this.languageId,
      this.language,
      this.createdAt,
      this.updatedAt});

  Languages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerId = json['astrologer_id'];
    languageId = json['language_id'];
    language = json['language'] != null
        ? new Language.fromJson(json['language'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_id'] = this.astrologerId;
    data['language_id'] = this.languageId;
    if (this.language != null) {
      data['language'] = this.language!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Language {
  int? id;
  String? code;
  String? name;
  String? nameNative;
  String? dir;

  Language({this.id, this.code, this.name, this.nameNative, this.dir});

  Language.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    nameNative = json['name_native'];
    dir = json['dir'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name'] = this.name;
    data['name_native'] = this.nameNative;
    data['dir'] = this.dir;
    return data;
  }
}

class Reviews {
  int? id;
  int? astrologerId;
  int? clientId;
  int? ratting;
  String? review;
  String? createdAt;
  String? updatedAt;
  Client? client;

  Reviews(
      {this.id,
      this.astrologerId,
      this.clientId,
      this.ratting,
      this.review,
      this.createdAt,
      this.updatedAt,
      this.client});

  Reviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerId = json['astrologer_id'];
    clientId = json['client_id'];
    ratting = json['ratting'];
    review = json['review'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    client =
        json['client'] != null ? new Client.fromJson(json['client']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_id'] = this.astrologerId;
    data['client_id'] = this.clientId;
    data['ratting'] = this.ratting;
    data['review'] = this.review;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.client != null) {
      data['client'] = this.client!.toJson();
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
  Null? deletedAt;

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
      this.deletedAt});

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
    deletedAt = json['deleted_at'];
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
    data['deleted_at'] = this.deletedAt;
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
  String? deletedAt;

  SingleExpertise(
      {this.id,
      this.name,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  SingleExpertise.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class Photos {
  int? id;
  int? astrologerServiceDetailId;
  String? file;
  String? createdAt;
  String? updatedAt;

  Photos(
      {this.id,
      this.astrologerServiceDetailId,
      this.file,
      this.createdAt,
      this.updatedAt});

  Photos.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerServiceDetailId = json['astrologer_service_detail_id'];
    file = json['file'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_service_detail_id'] = this.astrologerServiceDetailId;
    data['file'] = this.file;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Links {
  String? first;
  String? last;
  Null? prev;
  Null? next;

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
