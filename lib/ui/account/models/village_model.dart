

class VillageModel {
  int? id;
  String? gu;

  VillageModel({this.id, this.gu});

  VillageModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gu = json['gu'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['gu'] = this.gu;
    return data;
  }
}