class RateModel {

  final double? rate;
  final int? count;

  RateModel({this.rate, this.count});

  static RateModel fromJson(Map<String, dynamic> json){
    return RateModel(
      rate: double.parse(json["rate"].toString()),
      count: json["count"],
    );
  }
}