import 'package:astroyoni/data/models/user_model.dart';

class GetDetailsModel {
  UserModel? data;
  String ?message;
  GetDetailsModel({this.data ,this.message});

  GetDetailsModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new UserModel.fromJson(json['data']) : null;
    message = json['message'];    
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["message"] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();

    }

    return data;
  }
}

