// To parse this JSON data, do
//
//     final getAllChats = getAllChatsFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

GetAllChats getAllChatsFromJson(String str) => GetAllChats.fromJson(json.decode(str));

String getAllChatsToJson(GetAllChats data) => json.encode(data.toJson());

class GetAllChats {
    String? message;
    List<Chat>? chats;
    int? totalChats;

    GetAllChats({
        this.message,
        this.chats,
        this.totalChats,
    });

    factory GetAllChats.fromJson(Map<String, dynamic> json) => GetAllChats(
        message: json["message"],
        chats: json["chats"] == null ? [] : List<Chat>.from(json["chats"]!.map((x) => Chat.fromJson(x))),
        totalChats: json["totalChats"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "chats": chats == null ? [] : List<dynamic>.from(chats!.map((x) => x.toJson())),
        "totalChats": totalChats,
    };
}

class Chat {
    String? id;
    String? sessionId;
    String? title;
    DateTime? lastMessageAt;
    int? totalMessages;
    DateTime? createdAt;
    List<Message>? messages;

    Chat({
        this.id,
        this.sessionId,
        this.title,
        this.lastMessageAt,
        this.totalMessages,
        this.createdAt,
        this.messages,
    });

    factory Chat.fromJson(Map<String, dynamic> json) => Chat(
        id: json["id"],
        sessionId: json["sessionId"],
        title: json["title"],
        lastMessageAt: json["lastMessageAt"] == null ? null : DateTime.parse(json["lastMessageAt"]),
        totalMessages: json["totalMessages"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "sessionId": sessionId,
        "title": title,
        "lastMessageAt": lastMessageAt?.toIso8601String(),
        "totalMessages": totalMessages,
        "createdAt": createdAt?.toIso8601String(),
        "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
    };
}

class Message {
    Role? role;
    String? content;
    DateTime? timestamp;
    MessageType? messageType;
    String? imageUrl;

    Message({
        this.role,
        this.content,
        this.timestamp,
        this.messageType,
        this.imageUrl,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        role: roleValues.map[json["role"]]!,
        content: json["content"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
        messageType: messageTypeValues.map[json["messageType"]]!,
        imageUrl: json["imageUrl"],
    );

    Map<String, dynamic> toJson() => {
        "role": roleValues.reverse[role],
        "content": content,
        "timestamp": timestamp?.toIso8601String(),
        "messageType": messageTypeValues.reverse[messageType],
        "imageUrl": imageUrl,
    };
}

enum MessageType {
    IMAGE,
    TEXT
}

final messageTypeValues = EnumValues({
    "image": MessageType.IMAGE,
    "text": MessageType.TEXT
});

enum Role {
    ASSISTANT,
    USER
}

final roleValues = EnumValues({
    "assistant": Role.ASSISTANT,
    "user": Role.USER
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
