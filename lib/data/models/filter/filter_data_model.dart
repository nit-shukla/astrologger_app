class FilterDataModel {
  final String? status;
  final int ?code;
  final String? message;
  final FilterData? data;

  FilterDataModel({
    this.status,
    this.code,
    this.message,
    this.data,
  });

  factory FilterDataModel.fromJson(Map<String, dynamic> json) {
    return FilterDataModel(
      status: json['status'],
      code: json['code'],
      message: json['message'],
      data: FilterData.fromJson(json['data']),
    );
  }
}

class FilterData {
  final List<Skill> skill;
  final List<Language> languages;
  final List<GenderOption> gender;
  final List<Country> countries;
  final List<SortOption> sort;

  FilterData({
    required this.skill,
    required this.languages,
    required this.gender,
    required this.countries,
    required this.sort,
  });

  factory FilterData.fromJson(Map<String, dynamic> json) {
    return FilterData(
      skill: List<Skill>.from(json['skill'].map((x) => Skill.fromJson(x))),
      languages: List<Language>.from(json['languages'].map((x) => Language.fromJson(x))),
      gender: List<GenderOption>.from(json['gender'].map((x) => GenderOption.fromJson(x))),
      countries: List<Country>.from(json['countries'].map((x) => Country.fromJson(x))),
      sort: List<SortOption>.from(json['sort'].map((x) => SortOption.fromJson(x))),
    );
  }
}

class Skill {
  final int id;
  final String name;

  Skill({required this.id, required this.name});

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      id: json['id'],
      name: json['name'],
    );
  }
}

class Language {
  final int id;
  final String name;

  Language({required this.id, required this.name});

  factory Language.fromJson(Map<String, dynamic> json) {
    return Language(
      id: json['id'],
      name: json['name'],
    );
  }
}

class GenderOption {
  final String key;
  final String value;

  GenderOption({required this.key, required this.value});

  factory GenderOption.fromJson(Map<String, dynamic> json) {
    return GenderOption(
      key: json['key'],
      value: json['value'],
    );
  }
}

class Country {
  final int id;
  final String name;

  Country({required this.id, required this.name});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json['id'],
      name: json['name'],
    );
  }
}

class SortOption {
  final String key;
  final String value;

  SortOption({required this.key, required this.value});

  factory SortOption.fromJson(Map<String, dynamic> json) {
    return SortOption(
      key: json['key'],
      value: json['value'],
    );
  }
}
