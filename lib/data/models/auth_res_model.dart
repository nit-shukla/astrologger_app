import 'package:astroyoni/data/models/user_model.dart';

class AuthResModel {
  String? message;
  String? token;
  UserModel? user;

  AuthResModel({this.message, this.token, this.user});

  AuthResModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    token = json['token'];
    user = json['user'] != null ? new UserModel.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['token'] = this.token;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

