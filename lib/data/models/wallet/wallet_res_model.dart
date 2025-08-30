class WalletResModel {
  String? message;
  Balance? balance;

  WalletResModel({this.message, this.balance});

  WalletResModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    balance =
        json['balance'] != null ? new Balance.fromJson(json['balance']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.balance != null) {
      data['balance'] = this.balance!.toJson();
    }
    return data;
  }
}

class Balance {
  String? balance;

  Balance({this.balance});

  Balance.fromJson(Map<String, dynamic> json) {
    balance = json['balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['balance'] = this.balance;
    return data;
  }
}
