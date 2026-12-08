import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/models/conversation_model.dart';

/// Messages tab data: contacts online now and recent conversations.
class InboxModel {
  const InboxModel({this.activeContacts = const [], this.conversations = const []});

  factory InboxModel.fromJson(Map<String, dynamic> json) => InboxModel(
    activeContacts: (json['active_contacts'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(MemberModel.fromJson)
        .toList(),
    conversations: (json['conversations'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(ConversationModel.fromJson)
        .toList(),
  );

  final List<MemberModel> activeContacts;
  final List<ConversationModel> conversations;

  Map<String, dynamic> toJson() => {
    'active_contacts': activeContacts.map((member) => member.toJson()).toList(),
    'conversations': conversations.map((item) => item.toJson()).toList(),
  };

  InboxModel copyWith({
    List<MemberModel>? activeContacts,
    List<ConversationModel>? conversations,
  }) => InboxModel(
    activeContacts: activeContacts ?? this.activeContacts,
    conversations: conversations ?? this.conversations,
  );
}
