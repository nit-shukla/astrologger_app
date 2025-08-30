import 'package:astroyoni/data/models/astrologer_model.dart';

class GetSingleAstrologerModel {
  AstrologerModel? data;

  GetSingleAstrologerModel({this.data});

  GetSingleAstrologerModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new AstrologerModel.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

