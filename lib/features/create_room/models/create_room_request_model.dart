import 'package:vanglish/features/create_room/models/skill_level.dart';

/// Body of `POST /rooms`.
class CreateRoomRequestModel {
  const CreateRoomRequestModel({
    required this.name,
    required this.languageCode,
    required this.topic,
    required this.skillLevel,
    required this.isPrivate,
  });

  factory CreateRoomRequestModel.fromJson(Map<String, dynamic> json) => CreateRoomRequestModel(
    name: json['name'] as String? ?? '',
    languageCode: json['language'] as String? ?? '',
    topic: json['topic'] as String? ?? '',
    skillLevel: SkillLevel.values.firstWhere(
      (level) => level.apiValue == json['skill_level'],
      orElse: () => SkillLevel.beginner,
    ),
    isPrivate: json['is_private'] as bool? ?? false,
  );

  final String name;
  final String languageCode;
  final String topic;
  final SkillLevel skillLevel;
  final bool isPrivate;

  Map<String, dynamic> toJson() => {
    'name': name,
    'language': languageCode,
    'topic': topic,
    'skill_level': skillLevel.apiValue,
    'is_private': isPrivate,
  };

  CreateRoomRequestModel copyWith({
    String? name,
    String? languageCode,
    String? topic,
    SkillLevel? skillLevel,
    bool? isPrivate,
  }) => CreateRoomRequestModel(
    name: name ?? this.name,
    languageCode: languageCode ?? this.languageCode,
    topic: topic ?? this.topic,
    skillLevel: skillLevel ?? this.skillLevel,
    isPrivate: isPrivate ?? this.isPrivate,
  );
}
