
class DistrictModel {
  int id;
  String gu;

  DistrictModel({
    required this.id,
    required this.gu,
  });

  factory DistrictModel.fromJson(Map<String, dynamic> json) => DistrictModel(
    id: json["id"],
    gu: json["gu"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "gu": gu,
  };
}
