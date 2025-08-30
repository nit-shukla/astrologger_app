import 'package:astroyoni/data/models/astrologer_model.dart';

class GetAstrologersModel {
  List<AstrologerModel>? data;
  Links? links;
  Meta? meta;

  GetAstrologersModel({this.data, this.links, this.meta});

  GetAstrologersModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <AstrologerModel>[];
      json['data'].forEach((v) {
        data!.add(new AstrologerModel.fromJson(v));
      });
    }
    links = json['links'] != null ? new Links.fromJson(json['links']) : null;
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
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
  String? prev;
  String? next;

  Links({this.first, this.last, this.prev, this.next});

  Links.fromJson(Map<String, dynamic> json) {
    first = json['first'];
    last = json['last'];
    prev = json['prev'].toString();
    next = json['next'].toString();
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

