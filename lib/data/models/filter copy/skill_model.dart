class Skills {
  int? id;
  int? astrologerId;
  int? astrologySkillId;
  AstrologySkill? astrologySkill;
  String? createdAt;
  String? updatedAt;

  Skills(
      {this.id,
      this.astrologerId,
      this.astrologySkillId,
      this.astrologySkill,
      this.createdAt,
      this.updatedAt});

  Skills.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    astrologerId = json['astrologer_id'];
    astrologySkillId = json['astrology_skill_id'];
    astrologySkill = json['astrology_skill'] != null
        ? new AstrologySkill.fromJson(json['astrology_skill'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['astrologer_id'] = this.astrologerId;
    data['astrology_skill_id'] = this.astrologySkillId;
    if (this.astrologySkill != null) {
      data['astrology_skill'] = this.astrologySkill!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class AstrologySkill {
  int? id;
  String? name;
  String? description;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;

  AstrologySkill(
      {this.id,
      this.name,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  AstrologySkill.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}