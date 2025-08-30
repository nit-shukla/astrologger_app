import 'package:astroyoni/data/models/astrologer_model.dart';

class ChatReqModel {
  int? id;
  int? userId;
  int? astrologerId;
  String? status;
  String? updatedAt;
  String? createdAt;
  String? chatType;
  AstrologerModel? astrologer;

  ChatReqModel(
      {this.id,
      this.userId,
      this.astrologerId,
      this.status,
      this.chatType,
      this.updatedAt,
      this.createdAt,
      this.astrologer});

  ChatReqModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    astrologerId = json['astrologer_id'];
    status = json['status'];
    updatedAt = json['updated_at'];
    chatType = json['chat_type']; 
    createdAt = json['created_at'];
    astrologer = json['astrologer'] != null
        ? new AstrologerModel.fromJson(json['astrologer'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> ChatReqModel = new Map<String, dynamic>();
    ChatReqModel['id'] = this.id;
    ChatReqModel['user_id'] = this.userId;
    ChatReqModel['astrologer_id'] = this.astrologerId;
    ChatReqModel['status'] = this.status;
    ChatReqModel['updated_at'] = this.updatedAt;
    ChatReqModel['created_at'] = this.createdAt;
    ChatReqModel['chat_type'] = this.chatType;  
    if (this.astrologer != null) {
      ChatReqModel['astrologer'] = this.astrologer!.toJson();
    }
    return ChatReqModel;
  }
}

