class UserModel {
  int? id;
  int? userId;
  String? clientCode;
  String? name;
  var clientId;
  String? email;
  String? walletBalance;
  String? phoneNo;
  String? profilePhotoUrl;
  String? gender;
  String? dob;
  String? profileUpdateStatus;
  String? dobTime;
  String? placeOfBath;
  List<Languages>? languages;
  String? createdAt;
  String? updatedAt;

  UserModel(
      {this.id,
      this.userId,
      this.clientCode,
      this.name,
      this.profileUpdateStatus,
      this.email,
      this.walletBalance,
      this.clientId,
      this.phoneNo,
      this.profilePhotoUrl,
      this.gender,
      this.dob,
      this.dobTime,
      this.placeOfBath,
      this.languages,
      this.createdAt,
      this.updatedAt});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    clientCode = json['client_code'];
    name = json['name'];
    email = json['email'];
    phoneNo = json['phone_no'];
    walletBalance = json['wallet_balance']==null ? '0' : json['wallet_balance'].toString();
    profilePhotoUrl = json['profile_photo_url'];
    gender = json['gender'];
    dob = json['dob'];
    profileUpdateStatus = json['profile_update_status'];
    dobTime = json['dob_time'];
    placeOfBath = json['place_of_birth'];
    clientId  = json['client_id'];    
    if (json['languages'] != null) {
      languages = <Languages>[];
      json['languages'].forEach((v) {
        languages!.add(new Languages.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['user_id'] = userId;
    data['client_code'] = clientCode;
    data['name'] = name;
    data['email'] = email;
    data['phone_no'] = phoneNo;
    data['profile_photo_url'] = profilePhotoUrl;
    data['gender'] = gender;
    data['wallet_balance'] = walletBalance;
    data['dob'] = dob;
    data['dob_time'] = dobTime;
    data['client_id'] = clientId;
    data['place_of_birth'] = placeOfBath;
    if (languages != null) {
      data['languages'] = languages!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['profile_update_status'] = profileUpdateStatus;
    return data;
  }
}

class Languages {
  int? id;
  int? clientId;
  int? languageId;
  Language? language;
  String? createdAt;
  String? updatedAt;

  Languages(
      {this.id,
      this.clientId,
      this.languageId,
      this.language,
      this.createdAt,
      this.updatedAt});

  Languages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    clientId = json['client_id'];
    languageId = json['language_id'];
    language = json['language'] != null
        ? new Language.fromJson(json['language'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['client_id'] = clientId;
    data['language_id'] = languageId;
    if (language != null) {
      data['language'] = language!.toJson();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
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
    data['id'] = id;
    data['code'] = code;
    data['name'] = name;
    data['name_native'] = nameNative;
    data['dir'] = dir;
    return data;
  }
}
