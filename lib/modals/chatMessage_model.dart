// To parse this JSON data, do
//
//     final chatMessage = chatMessageFromJson(jsonString);

// ignore_for_file: file_names

import 'dart:convert';

ChatMessage chatMessageFromJson(String str) => ChatMessage.fromJson(json.decode(str));

String chatMessageToJson(ChatMessage data) => json.encode(data.toJson());

class ChatMessage {
    String? message;
    Chat? chat;

    ChatMessage({
        this.message,
        this.chat,
    });

    factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        message: json["message"],
        chat: json["chat"] == null ? null : Chat.fromJson(json["chat"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "chat": chat?.toJson(),
    };
}

class Chat {
    String? chatId;
    String? sessionId;
    String? title;
    List<Message>? messages;
    int? totalMessages;
    DateTime? lastMessageAt;
    DateTime? createdAt;

    Chat({
        this.chatId,
        this.sessionId,
        this.title,
        this.messages,
        this.totalMessages,
        this.lastMessageAt,
        this.createdAt,
    });

    factory Chat.fromJson(Map<String, dynamic> json) => Chat(
        chatId: json["chatId"],
        sessionId: json["sessionId"],
        title: json["title"],
        messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
        totalMessages: json["totalMessages"],
        lastMessageAt: json["lastMessageAt"] == null ? null : DateTime.parse(json["lastMessageAt"]),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    );

    Map<String, dynamic> toJson() => {
        "chatId": chatId,
        "sessionId": sessionId,
        "title": title,
        "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
        "totalMessages": totalMessages,
        "lastMessageAt": lastMessageAt?.toIso8601String(),
        "createdAt": createdAt?.toIso8601String(),
    };
}

class Message {
    String? role;
    String? content;
    DateTime? timestamp;
    String? messageType;
    String? imageUrl;

    Message({
        this.role,
        this.content,
        this.timestamp,
        this.messageType,
        this.imageUrl,
    });

    factory Message.fromJson(Map<String, dynamic> json) => Message(
        role: json["role"],
        content: json["content"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
        messageType: json["messageType"],
        imageUrl: json["imageUrl"],
    );

    Map<String, dynamic> toJson() => {
        "role": role,
        "content": content,
        "timestamp": timestamp?.toIso8601String(),
        "messageType": messageType,
        "imageUrl": imageUrl,
    };
}
