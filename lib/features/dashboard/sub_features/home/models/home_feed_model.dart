import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/active_user_model.dart';

/// Everything the home tab shows, loaded in one call.
class HomeFeedModel {
  const HomeFeedModel({
    this.userAvatar,
    this.activeUsers = const [],
    this.recentRooms = const [],
    this.rooms = const [],
  });

  factory HomeFeedModel.fromJson(Map<String, dynamic> json) => HomeFeedModel(
    userAvatar: json['user_avatar'] as String?,
    activeUsers: _list(json['active_users'], ActiveUserModel.fromJson),
    recentRooms: _list(json['recent_rooms'], RoomModel.fromJson),
    rooms: _list(json['rooms'], RoomModel.fromJson),
  );

  /// Logged-in user's photo for the header.
  final String? userAvatar;
  final List<ActiveUserModel> activeUsers;
  final List<RoomModel> recentRooms;
  final List<RoomModel> rooms;

  Map<String, dynamic> toJson() => {
    'user_avatar': userAvatar,
    'active_users': activeUsers.map((user) => user.toJson()).toList(),
    'recent_rooms': recentRooms.map((room) => room.toJson()).toList(),
    'rooms': rooms.map((room) => room.toJson()).toList(),
  };

  HomeFeedModel copyWith({
    String? userAvatar,
    List<ActiveUserModel>? activeUsers,
    List<RoomModel>? recentRooms,
    List<RoomModel>? rooms,
  }) => HomeFeedModel(
    userAvatar: userAvatar ?? this.userAvatar,
    activeUsers: activeUsers ?? this.activeUsers,
    recentRooms: recentRooms ?? this.recentRooms,
    rooms: rooms ?? this.rooms,
  );

  static List<T> _list<T>(Object? value, T Function(Map<String, dynamic>) parse) =>
      (value as List<dynamic>? ?? []).whereType<Map<String, dynamic>>().map(parse).toList();
}
