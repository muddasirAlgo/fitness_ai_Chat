// To parse this JSON data, do
//
//     final userProfile = userProfileFromJson(jsonString);

import 'dart:convert';

UserProfile userProfileFromJson(String str) => UserProfile.fromJson(json.decode(str));

String userProfileToJson(UserProfile data) => json.encode(data.toJson());

class UserProfile {
    String? user;
    Profile? profile;
    HealthMetrics? healthMetrics;

    UserProfile({
        this.user,
        this.profile,
        this.healthMetrics,
    });

    factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        user: json["user"],
        profile: json["profile"] == null ? null : Profile.fromJson(json["profile"]),
        healthMetrics: json["healthMetrics"] == null ? null : HealthMetrics.fromJson(json["healthMetrics"]),
    );

    Map<String, dynamic> toJson() => {
        "user": user,
        "profile": profile?.toJson(),
        "healthMetrics": healthMetrics?.toJson(),
    };
}

class HealthMetrics {
    double? height;
    double? weight;
    DateTime? dob;
    double? dailyIntakeProteins;
    double? dailyIntakeCalories;
    double? fat;
    double? bmi;
    int? age;

    HealthMetrics({
        this.height,
        this.weight,
        this.dob,
        this.dailyIntakeProteins,
        this.dailyIntakeCalories,
        this.fat,
        this.bmi,
        this.age,
    });

    factory HealthMetrics.fromJson(Map<String, dynamic> json) => HealthMetrics(
        height: json["height"]?.toDouble(),
        weight: json["weight"]?.toDouble(),
        dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
        dailyIntakeProteins: json["dailyIntakeProteins"]?.toDouble(),
        dailyIntakeCalories: json["dailyIntakeCalories"]?.toDouble(),
        fat: json["fat"]?.toDouble(),
        bmi: json["bmi"]?.toDouble(),
        age: json["age"],
    );

    Map<String, dynamic> toJson() => {
        "height": height,
        "weight": weight,
        "dob": dob?.toIso8601String(),
        "dailyIntakeProteins": dailyIntakeProteins,
        "dailyIntakeCalories": dailyIntakeCalories,
        "fat": fat,
        "bmi": bmi,
        "age": age,
    };
}

class Profile {
    String? name;
    String? username;
    String? email;
    String? phoneNumber;
    String? location;
    String? address;
    String? purposeOfJoining;
    bool? isProfileComplete;

    Profile({
        this.name,
        this.username,
        this.email,
        this.phoneNumber,
        this.location,
        this.address,
        this.purposeOfJoining,
        this.isProfileComplete,
    });

    factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        name: json["name"],
        username: json["username"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        location: json["location"],
        address: json["address"],
        purposeOfJoining: json["purposeOfJoining"],
        isProfileComplete: json["isProfileComplete"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "username": username,
        "email": email,
        "phoneNumber": phoneNumber,
        "location": location,
        "address": address,
        "purposeOfJoining": purposeOfJoining,
        "isProfileComplete": isProfileComplete,
    };
}
