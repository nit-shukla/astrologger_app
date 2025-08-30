
class FilterModel {
  List<String>? sortBy;
  List<String>? skills;
  List<String>? languages;
  List<String>? gender;
  List<String>? expertises;
  List<String>? country;
  String ?serviceType;

  FilterModel({
    this.sortBy,
    this.skills,
    this.serviceType,
    this.languages,
    this.expertises,
    this.gender,
    this.country,
  });

  factory FilterModel.fromJson(Map<String, dynamic> json) {
    return FilterModel(
      sortBy: List<String>.from(json['sortBy'] ?? []),
      serviceType: json['service_type'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      languages: List<String>.from(json['languages'] ?? []),
      gender: List<String>.from(json['gender'] ?? []),
      expertises : List<String>.from(json['expertises'] ?? []),
      country: List<String>.from(json['country'] ?? []),
    );
  }

 Map<String, dynamic> toJson() {
  final Map<String, dynamic> data = {};

  if (sortBy != null && sortBy!.isNotEmpty) {
    data['sortBy'] = sortBy;
  }
  if (skills != null && skills!.isNotEmpty) {
    data['skills'] = skills;
  }
  if (languages != null && languages!.isNotEmpty) {
    data['languages'] = languages;
  }
  if (gender != null && gender!.isNotEmpty) {
    data['gender'] = gender;
  }
  if (country != null && country!.isNotEmpty) {
    data['country'] = country;
  }
  if(serviceType != null && serviceType!.isNotEmpty) {  
    data['service_type'] = serviceType;
  }
  if(expertises != null && expertises!.isNotEmpty)  {
    data['expertises'] = expertises;
  }

  return data;
}

FilterModel copyWith({
  List<String>? sortBy,
  List<String>? skills,
  List<String>? languages,
  List<String>? gender,
  List<String>? country,
  String? serviceType,
  List<String>? expertises,
}) {
  return FilterModel(
    sortBy: sortBy ?? this.sortBy,
    skills: skills ?? this.skills,
    expertises: expertises ?? this.expertises,
    languages: languages ?? this.languages,
    gender: gender ?? this.gender,
    country: country ?? this.country,
    serviceType: serviceType ?? this.serviceType,
  );
}

}
