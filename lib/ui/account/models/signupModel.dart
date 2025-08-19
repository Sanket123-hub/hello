

class SignupModel {
  int? status;
  Data? data;
  String? message;

  SignupModel({this.status, this.data, this.message});

  SignupModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  int? id;
  String? type;
  String? name;
  String? email;
  String? mobileNumber;
  String? gst;
  String? panCard;
  String? companyName;
  String? address;
  String? aadharCard;
  String? token;

  Data(
      {this.id,
        this.type,
        this.name,
        this.email,
        this.mobileNumber,
        this.gst,
        this.panCard,
        this.companyName,
        this.address,
        this.aadharCard,
        this.token});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    name = json['name'];
    email = json['email'];
    mobileNumber = json['mobile_number'];
    gst = json['gst'];
    panCard = json['pan_card'];
    companyName = json['company_name'];
    address = json['address'];
    aadharCard = json['aadhar_card'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type'] = this.type;
    data['name'] = this.name;
    data['email'] = this.email;
    data['mobile_number'] = this.mobileNumber;
    data['gst'] = this.gst;
    data['pan_card'] = this.panCard;
    data['company_name'] = this.companyName;
    data['address'] = this.address;
    data['aadhar_card'] = this.aadharCard;
    data['token'] = this.token;
    return data;
  }
}
