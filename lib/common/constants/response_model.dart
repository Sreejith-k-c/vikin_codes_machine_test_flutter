class ResponseModel {
  dynamic data;
  String status;
  bool value;
  String token;
  String? error;

  ResponseModel({
    this.data,
    required this.status,
    required this.value,
    this.token = "",
    this.error,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    final accessToken = json["data"] != null
        ? (json["data"]["access"] ?? "")
        : "";

    return ResponseModel(
      data: json["data"],
      status: json["success"].toString(),
      value:
          json["success"].toString() == "6000" ||
          json["success"].toString() == "200",
      token: accessToken,
      error: json["error"],
    );
  }
}
