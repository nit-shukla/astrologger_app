class AllFilterModel {
  Data? data;

  AllFilterModel({this.data});

  AllFilterModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<FilterSkill>? skills;
  List<FilterLanguage>? language;
  List<Gender>? gender;
  List<SortBy>? sortBy;
  List<Expertise>? expertise;
  List<Country>? country;

  Data({this.skills, this.language,this.expertise, this.gender, this.sortBy, this.country});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['skills'] != null) {
      skills = <FilterSkill>[];
      json['skills'].forEach((v) {
        skills!.add(new FilterSkill.fromJson(v));
      });
    }
   if (json['expertise'] != null) {
      expertise = <Expertise>[];
      json['expertise'].forEach((v) {
        expertise!.add(new Expertise.fromJson(v));
      });
    }
    if (json['language'] != null) {
      language = <FilterLanguage>[];
      json['language'].forEach((v) {
        language!.add(new FilterLanguage.fromJson(v));
      });
    }
    if (json['gender'] != null) {
      gender = <Gender>[];
      json['gender'].forEach((v) {
        gender!.add(new Gender.fromJson(v));
      });
    }
    if (json['sortBy'] != null) {
      sortBy = <SortBy>[];
      json['sortBy'].forEach((v) {
        sortBy!.add(new SortBy.fromJson(v));
      });
    }
    if (json['country'] != null) {
      country = <Country>[];
      json['country'].forEach((v) {
        country!.add(new Country.fromJson(v));
      });
    }
    
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.skills != null) {
      data['skills'] = this.skills!.map((v) => v.toJson()).toList();
    }
    if (this.language != null) {
      data['language'] = this.language!.map((v) => v.toJson()).toList();
    }
    if (this.gender != null) {
      data['gender'] = this.gender!.map((v) => v.toJson()).toList();
    }
    if (this.sortBy != null) {
      data['sortBy'] = this.sortBy!.map((v) => v.toJson()).toList();
    }
    if (this.country != null) {
      data['country'] = this.country!.map((v) => v.toJson()).toList();
    }
    if (this.expertise != null) {
      data['expertise'] = this.expertise!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class FilterSkill {
  int? id;
  String? name;
  String? description;
  String? createdAt;
  String? updatedAt;


  FilterSkill(
      {this.id,
      this.name,
      this.description,
      this.createdAt,
      this.updatedAt,
   });

  FilterSkill.fromJson(Map<String, dynamic> json) {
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

class FilterLanguage {
  int? id;
  String? code;
  String? name;
  String? nameNative;
  String? dir;

  FilterLanguage({this.id, this.code, this.name, this.nameNative, this.dir});

  FilterLanguage.fromJson(Map<String, dynamic> json) {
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

class Gender {
  String? name;
  String? value;

  Gender({this.name, this.value});

  Gender.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['value'] = this.value;
    return data;
  }
}

class SortBy {
  String? name;
  String? value;
  String? filterKey;

  SortBy({this.name, this.value, this.filterKey});

  SortBy.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
    filterKey = json['filter_key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['value'] = this.value;
    data['filter_key'] = this.filterKey;
    return data;
  }
}


class Country {
  int? id;
  String? iso2;
  String? name;
  int? status;
  String? phoneCode;
  String? iso3;
  String? region;
  String? subregion;

  Country(
      {this.id,
      this.iso2,
      this.name,
      this.status,
      this.phoneCode,
      this.iso3,
      this.region,
      this.subregion});

  Country.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    iso2 = json['iso2'];
    name = json['name'];
    status = json['status'];
    phoneCode = json['phone_code'];
    iso3 = json['iso3'];
    region = json['region'];
    subregion = json['subregion'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['iso2'] = this.iso2;
    data['name'] = this.name;
    data['status'] = this.status;
    data['phone_code'] = this.phoneCode;
    data['iso3'] = this.iso3;
    data['region'] = this.region;
    data['subregion'] = this.subregion;
    return data;
  }
}

class Expertise {
  int? id;
  String? name;
  String? image;
  String? createdAt;

  Expertise(
      {this.id,
      this.name,
      this.image,
      this.createdAt,
   });

  Expertise.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image'] = this.image;
    data['created_at'] = this.createdAt;
    return data;
  }
}
