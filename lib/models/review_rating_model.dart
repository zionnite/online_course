// To parse this JSON data, do
//
//     final reviewRatingModel = reviewRatingModelFromJson(jsonString);

import 'dart:convert';

ReviewRatingModel reviewRatingModelFromJson(String str) => ReviewRatingModel.fromJson(json.decode(str));

String reviewRatingModelToJson(ReviewRatingModel data) => json.encode(data.toJson());

class ReviewRatingModel {
  final bool status;
  final List<ReviewDatum> reviewData;

  ReviewRatingModel({
    required this.status,
    required this.reviewData,
  });

  ReviewRatingModel copyWith({
    bool? status,
    List<ReviewDatum>? reviewData,
  }) =>
      ReviewRatingModel(
        status: status ?? this.status,
        reviewData: reviewData ?? this.reviewData,
      );

  factory ReviewRatingModel.fromJson(Map<String, dynamic> json) => ReviewRatingModel(
        status: json["status"],
        reviewData: List<ReviewDatum>.from(json["reviewData"].map((x) => ReviewDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "reviewData": List<dynamic>.from(reviewData.map((x) => x.toJson())),
      };
}

class ReviewDatum {
  late String reviewId;
  late String prodId;
  late dynamic customerName;
  late String customerImg;
  late String reviewTitle;
  late String reviewStatement;
  late double reviewStars;
  late String time;
  late String day;
  late String month;
  late String year;
  late String dateCreated;
  late String formatDate;
  late int reviewHelpful;
  late bool reviewChecker;
  late bool reviewFlag;
  late List<Reply> replies;

  ReviewDatum({
    required this.reviewId,
    required this.prodId,
    required this.customerName,
    required this.customerImg,
    required this.reviewTitle,
    required this.reviewStatement,
    required this.reviewStars,
    required this.time,
    required this.day,
    required this.month,
    required this.year,
    required this.dateCreated,
    required this.formatDate,
    required this.reviewHelpful,
    required this.reviewChecker,
    required this.reviewFlag,
    required this.replies,
  });

  ReviewDatum copyWith({
    String? reviewId,
    String? prodId,
    dynamic customerName,
    String? customerImg,
    String? reviewTitle,
    String? reviewStatement,
    double? reviewStars,
    String? time,
    String? day,
    String? month,
    String? year,
    String? dateCreated,
    String? formatDate,
    int? reviewHelpful,
    bool? reviewChecker,
    bool? reviewFlag,
    List<Reply>? replies,
  }) =>
      ReviewDatum(
        reviewId: reviewId ?? this.reviewId,
        prodId: prodId ?? this.prodId,
        customerName: customerName ?? this.customerName,
        customerImg: customerImg ?? this.customerImg,
        reviewTitle: reviewTitle ?? this.reviewTitle,
        reviewStatement: reviewStatement ?? this.reviewStatement,
        reviewStars: reviewStars ?? this.reviewStars,
        time: time ?? this.time,
        day: day ?? this.day,
        month: month ?? this.month,
        year: year ?? this.year,
        dateCreated: dateCreated ?? this.dateCreated,
        formatDate: formatDate ?? this.formatDate,
        reviewHelpful: reviewHelpful ?? this.reviewHelpful,
        reviewChecker: reviewChecker ?? this.reviewChecker,
        reviewFlag: reviewFlag ?? this.reviewFlag,
        replies: replies ?? this.replies,
      );

  factory ReviewDatum.fromJson(Map<String, dynamic> json) => ReviewDatum(
        reviewId: json["review_id"],
        prodId: json["prod_id"],
        customerName: json["customer_name"],
        customerImg: json["customer_img"],
        reviewTitle: json["review_title"],
        reviewStatement: json["review_statement"],
        reviewStars: json["review_stars"]?.toDouble(),
        time: json["time"],
        day: json["day"],
        month: json["month"],
        year: json["year"],
        dateCreated: json["date_created"],
        formatDate: json["format_date"],
        reviewHelpful: json["review_helpful"],
        reviewChecker: json["review_checker"],
        reviewFlag: json["review_flag"],
        replies: List<Reply>.from(json["replies"].map((x) => Reply.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "review_id": reviewId,
        "prod_id": prodId,
        "customer_name": customerName,
        "customer_img": customerImg,
        "review_title": reviewTitle,
        "review_statement": reviewStatement,
        "review_stars": reviewStars,
        "time": time,
        "day": day,
        "month": month,
        "year": year,
        "date_created": dateCreated,
        "format_date": formatDate,
        "review_helpful": reviewHelpful,
        "review_checker": reviewChecker,
        "review_flag": reviewFlag,
        "replies": List<dynamic>.from(replies.map((x) => x.toJson())),
      };
}

class Reply {
  final String replyId;
  final String prodId;
  final String reviewId;
  final String storeOwnerId;
  final String reply;
  final String time;

  Reply({
    required this.replyId,
    required this.prodId,
    required this.reviewId,
    required this.storeOwnerId,
    required this.reply,
    required this.time,
  });

  Reply copyWith({
    String? replyId,
    String? prodId,
    String? reviewId,
    String? storeOwnerId,
    String? reply,
    String? time,
  }) =>
      Reply(
        replyId: replyId ?? this.replyId,
        prodId: prodId ?? this.prodId,
        reviewId: reviewId ?? this.reviewId,
        storeOwnerId: storeOwnerId ?? this.storeOwnerId,
        reply: reply ?? this.reply,
        time: time ?? this.time,
      );

  factory Reply.fromJson(Map<String, dynamic> json) => Reply(
        replyId: json["reply_id"],
        prodId: json["prod_id"],
        reviewId: json["review_id"],
        storeOwnerId: json["store_owner_id"],
        reply: json["reply"],
        time: json["time"],
      );

  Map<String, dynamic> toJson() => {
        "reply_id": replyId,
        "prod_id": prodId,
        "review_id": reviewId,
        "store_owner_id": storeOwnerId,
        "reply": reply,
        "time": time,
      };
}
