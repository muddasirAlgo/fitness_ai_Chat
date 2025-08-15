// To parse this JSON data, do
//
//     final dailyInput = dailyInputFromJson(jsonString);

import 'dart:convert';

DailyInput dailyInputFromJson(String str) => DailyInput.fromJson(json.decode(str));

String dailyInputToJson(DailyInput data) => json.encode(data.toJson());

class DailyInput {
    String? message;
    DateTime? date;
    bool? hasData;
    Summary? summary;
    List<String>? recommendations;

    DailyInput({
        this.message,
        this.date,
        this.hasData,
        this.summary,
        this.recommendations,
    });

    factory DailyInput.fromJson(Map<String, dynamic> json) => DailyInput(
        message: json["message"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        hasData: json["hasData"],
        summary: json["summary"] == null ? null : Summary.fromJson(json["summary"]),
        recommendations: json["recommendations"] == null ? [] : List<String>.from(json["recommendations"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "hasData": hasData,
        "summary": summary?.toJson(),
        "recommendations": recommendations == null ? [] : List<dynamic>.from(recommendations!.map((x) => x)),
    };
}

class Summary {
    int? steps;
    int? caloriesBurned;
    double? waterIntake;
    double? waterGoal;
    int? waterIntakePercentage;
    double? sleepHours;
    String? sleepQuality;
    double? weight;
    String? activityType;
    int? duration;
    String? intensityLevel;
    String? howAreYouFeeling;
    int? activityScore;
    int? overallWellnessScore;

    Summary({
        this.steps,
        this.caloriesBurned,
        this.waterIntake,
        this.waterGoal,
        this.waterIntakePercentage,
        this.sleepHours,
        this.sleepQuality,
        this.weight,
        this.activityType,
        this.duration,
        this.intensityLevel,
        this.howAreYouFeeling,
        this.activityScore,
        this.overallWellnessScore,
    });

    factory Summary.fromJson(Map<String, dynamic> json) => Summary(
        steps: json["steps"],
        caloriesBurned: json["caloriesBurned"],
        waterIntake: json["waterIntake"]?.toDouble(),
        waterGoal: json["waterGoal"]?.toDouble(),
        waterIntakePercentage: json["waterIntakePercentage"],
        sleepHours: json["sleepHours"]?.toDouble(),
        sleepQuality: json["sleepQuality"],
        weight: json["weight"]?.toDouble(),
        activityType: json["activityType"],
        duration: json["duration"],
        intensityLevel: json["intensityLevel"],
        howAreYouFeeling: json["howAreYouFeeling"],
        activityScore: json["activityScore"],
        overallWellnessScore: json["overallWellnessScore"],
    );

    Map<String, dynamic> toJson() => {
        "steps": steps,
        "caloriesBurned": caloriesBurned,
        "waterIntake": waterIntake,
        "waterGoal": waterGoal,
        "waterIntakePercentage": waterIntakePercentage,
        "sleepHours": sleepHours,
        "sleepQuality": sleepQuality,
        "weight": weight,
        "activityType": activityType,
        "duration": duration,
        "intensityLevel": intensityLevel,
        "howAreYouFeeling": howAreYouFeeling,
        "activityScore": activityScore,
        "overallWellnessScore": overallWellnessScore,
    };
}
