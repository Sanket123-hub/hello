

class DropDownModel {
  int id;
  String gu;

  DropDownModel({
    required this.id,
    required this.gu,
  });

  factory DropDownModel.fromJson(Map<String, dynamic> json) => DropDownModel(
    id: json["id"],
    gu: json["gu"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "gu": gu,
  };
}
