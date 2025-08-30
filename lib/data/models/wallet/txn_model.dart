class TxnModel {
  int? id;
  String? type;
  String? amount;
  int? walletId;
  int? payableId;
  Meta? meta;
  String? createdAt;

  TxnModel(
      {this.id,
      this.type,
      this.amount,
      this.walletId,
      this.payableId,
      this.meta,
      this.createdAt});

  TxnModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    amount = json['amount'];
    walletId = json['wallet_id'];
    payableId = json['payable_id'];
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type'] = this.type;
    data['amount'] = this.amount;
    data['wallet_id'] = this.walletId;
    data['payable_id'] = this.payableId;
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    data['created_at'] = this.createdAt;
    return data;
  }
}

class Meta {
  String? massage;

  Meta({this.massage});

  Meta.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['massage'] = this.massage;
    return data;
  }
}