// To parse this JSON data, do
//
//     final bulkModel = bulkModelFromJson(jsonString);

import 'dart:convert';

BulkModel bulkModelFromJson(String str) => BulkModel.fromJson(json.decode(str));



class BulkModel {
  // DateTime? createdTime;
  final String? docId;
  final String? productImage;
  final String? firstItem;
  final String? secondItem;
  final String? thirdItem;
  final String? fourthItem;
  final String? fifthItem;
  final String? sixItem;
  final String? sevenItem;
  final String? createdAtDate;
  final String? authorEmail;
  final String? bookName;
  final String? userID;
  final String? aboutBook;
  final String? aboutAuthor;
  final String? reviews;
  final String? language;
  final String? authorName;
  final String? authorCity;
  final String? bookDescription;
  final int? paperType;
  final int? firstQuantity;
  final int? secondQuantity;
  final int? thirdQuantity;
  final int? fourthQuantity;
  final int? fifthQuantity;
  final int? sixQuantity;
  final int? sevenQuantity;
  final int? authorNumber;
  final int? createdAt;
  final int? invoiceNo;
  final double? pages;
  final double? quantity;
  final double? priceone;
  final int? pricefirst;
  final double? pricetwo;
  final double? pricethree;
  final double? pricefour;
  final double? pricefive;
  final double? pricesix;
  final double? priceseven;
  final double? totalcost;
  final int? totalPrice;
  final double? grandtotalcost;
  final double? percopycost;
  final double? foldingprice;
  final double? copies;
  final double? binding;
  final double? profit;
  final double? profittot;

  bool? onDiscount;
  double? discount;

  BulkModel({
    this.docId,
    // this.createdTime,
    this.firstItem,
    this.secondItem,
    this.thirdItem,
    this.fourthItem,
    this.fifthItem,
    this.sixItem,
    this.sevenItem,
    this.firstQuantity,
    this.secondQuantity,
    this.thirdQuantity,
    this.fourthQuantity,
    this.fifthQuantity,
    this.sixQuantity,
    this.sevenQuantity,
    this.paperType,
    this.authorEmail,
    this.language,
    this.authorCity,
    this.authorNumber,
    this.bookDescription,
    this.aboutBook,
    this.aboutAuthor,
    this.reviews,
    this.createdAt,
    this.invoiceNo,
    this.productImage,
    this.quantity,
    this.authorName,
    this.bookName,
    this.userID,
    this.pages,
    this.priceone,
    this.pricefirst,
    this.pricetwo,
    this.pricethree,
    this.pricefour,
    this.pricefive,
    this.pricesix,
    this.priceseven,
    this.totalcost,
    this.grandtotalcost,
    this.percopycost,
    this.foldingprice,
    this.copies,
    this.binding,
    this.profit,
    this.profittot,
    this.totalPrice,
    this.createdAtDate,
    this.onDiscount = false,
    this.discount = 0.0,
  });

  factory BulkModel.fromJson(Map<String, dynamic> json) => BulkModel(
    docId: json["docId"],
    // createdTime :  json["createdTime"].toDate(),
    quantity: json["quantity"],
    firstItem: json["firstItem"],
    secondItem: json["secondItem"],
    thirdItem: json["thirdItem"],
    fourthItem: json["fourthItem"],
    fifthItem: json["fifthItem"],
    sixItem: json["sixItem"],
    sevenItem: json["sevenItem"],
    firstQuantity: json["firstQuantity"],
    secondQuantity: json["secondQuantity"],
    thirdQuantity: json["thirdQuantity"],
    invoiceNo: json["invoiceNo"],
    fourthQuantity: json["fourthQuantity"],
    fifthQuantity: json["fifthQuantity"],
    sixQuantity: json["sixQuantity"],
    sevenQuantity: json["sevenQuantity"],
    language: json["language"],
    createdAtDate: json["createdAtDate"],
    createdAt: json["createdAt"],
    productImage: json["productImage"],
    authorEmail: json["authorEmail"],
    aboutBook: json["aboutBook"],
    bookDescription: json["bookDescription"],
    aboutAuthor: json["aboutAuthor"],
    reviews: json["reviews"],
    authorNumber: json["authorNumber"],
    authorName: json["authorName"],
    authorCity: json["authorCity"],
    paperType: json["paperType"],
    bookName: json["bookName"],
    userID: json["userID"],
    pages: json["pages"],
    priceone: json["priceone"],
    pricefirst: json["pricefirst"],
    pricetwo: json["pricetwo"],
    pricethree: json["pricethree"],
    pricefour: json["pricefour"],
    pricefive: json["pricefive"],
    pricesix: json["pricesix"],
    priceseven: json["priceseven"],
    totalcost: json["totalcost"],
    grandtotalcost: json["grandtotalcost"],
    profittot: json["profittot"],
    totalPrice: json["totalPrice"],
    percopycost: json["percopycost"],
    foldingprice: json["foldingprice"],
    copies: json["copies"],
    binding: json["binding"],
    profit: json["profit"]?.toDouble(),
    onDiscount: json["onDiscount"],
    discount: json["discount"]?.toDouble(),

  );

  Map<String, dynamic> toJson(String bulkId) => {
    "docId": bulkId,
    "authorEmail": authorEmail,
    // "createdTime": createdTime,
    "createdAtDate": createdAtDate,
    "productImage": productImage,
    "quantity": quantity,
    "firstItem": firstItem,
    "secondItem": secondItem,
    "thirdItem": thirdItem,
    "fourthItem": fourthItem,
    "fifthItem": fifthItem,
    "sixItem": sixItem,
    "sevenItem": sevenItem,
    "firstQuantity": firstQuantity,
    "secondQuantity": secondQuantity,
    "thirdQuantity": thirdQuantity,
    "fourthQuantity": fourthQuantity,
    "fifthQuantity": fifthQuantity,
    "sixQuantity": sixQuantity,
    "sevenQuantity": sevenQuantity,
    "createdAt": createdAt,
    "language": language,
    "invoiceNo": invoiceNo,
    "paperType": paperType,
    "authorName": authorName,
    "aboutBook": aboutBook,
    "bookDescription": bookDescription,
    "aboutAuthor": aboutAuthor,
    "reviews": reviews,
    "authorNumber": authorNumber,
    "authorCity": authorCity,
    "bookName": bookName,
    "pages": pages,
    "userID": userID,
    "priceone": priceone,
    "pricefirst": pricefirst,
    "pricetwo": pricetwo,
    "pricethree": pricethree,
    "pricefour": pricefour,
    "pricefive": pricefive,
    "pricesix": pricesix,
    "priceseven": priceseven,
    "totalcost": totalcost,
    "grandtotalcost": grandtotalcost,
    "foldingprice": foldingprice,
    "percopycost": percopycost,
    "profittot": profittot,
    "totalPrice": totalPrice,
    "copies": copies,
    "binding": binding,
    "profit": profit,
    "onDiscount": onDiscount,
    "discount": discount,

  };
  void setDiscount(double discountValue) {
    onDiscount = true;
    discount = discountValue;
  }
}
