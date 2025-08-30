class WalletHistoryModel {
  List<Data>? data;

  WalletHistoryModel({this.data});

  WalletHistoryModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    if (data != null) {
      result['data'] = data!.map((v) => v.toJson()).toList();
    }
    return result;
  }
}

class Data {
  int? id;
  String? type;
  String? amount;
  int? walletId;
  int? payableId;
  List<Meta>? meta;
  String? createdAt;

  Data({
    this.id,
    this.type,
    this.amount,
    this.walletId,
    this.payableId,
    this.meta,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    amount = json['amount'].toString();
    walletId = json['wallet_id'];
    payableId = json['payable_id'];

    if (json['meta'] != null) {
      meta = [];
      if (json['meta'] is List) {
        meta = (json['meta'] as List)
            .map((v) => Meta.fromJson(v))
            .toList();
      } else if (json['meta'] is Map) {
        meta!.add(Meta.fromJson(json['meta']));
      }
    }

    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    result['id'] = id;
    result['type'] = type;
    result['amount'] = amount;
    result['wallet_id'] = walletId;
    result['payable_id'] = payableId;
    if (meta != null) {
      result['meta'] = meta!.map((v) => v.toJson()).toList();
    }
    result['created_at'] = createdAt;
    return result;
  }
}

class Meta {
  String? massage;
  dynamic data; // Can hold nested booking or other dynamic data

  Meta({this.massage, this.data});

  Meta.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    data = json['data']; // store raw data, could be Map or List
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    if (massage != null) result['massage'] = massage;
    if (data != null) result['data'] = data;
    return result;
  }
}
