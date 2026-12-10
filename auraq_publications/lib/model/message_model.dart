// class MessageModel{
//   String? messageId;
//   String? sender;
//   String? text;
//   bool? seen;
//   DateTime? createdon;
//   DateTime? date;
//
//   MessageModel({this.sender, this.text, this.seen, this.createdon, this.messageId, this.date});
//   MessageModel.fromMap(Map<String, dynamic> map) {
//     sender = map["sender"];
//     text = map["text"];
//     seen = map["seen"];
//     // createdon = map["createdon"];
//     createdon =   map["createdon"].toDate();
//     date =   map["date"].toDate();
//     messageId = map["messageId"];
//
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       "sender" : sender,
//       "text" : text,
//       "seen" : seen,
//       "createdon" : createdon,
//       "messageId" : messageId,
//       "date" : date,
//     };
//   }
//
// }
class MessageModel{

  String? messageId;
  String? sender;
  String? text;
  String? imageUrl;
  String? audioUrl;
  String? videoUrl;
  bool? seen;
  DateTime? createdon;
  DateTime? date;

  MessageModel({this.sender, this.text, this.seen, this.createdon,
    this.audioUrl,
    this.messageId, this.date, this.imageUrl, this.videoUrl});
  MessageModel.fromMap(Map<String, dynamic> map) {
    sender = map["sender"];
    text = map["text"];
    audioUrl = map["audioUrl"];
    videoUrl = map["videoUrl"];
    imageUrl = map["imageUrl"];
    seen = map["seen"];
    // createdon = map["createdon"];
    createdon =   map["createdon"].toDate();
    date =   map["date"].toDate();
    messageId = map["messageId"];

  }

  Map<String, dynamic> toMap() {
    return {
      "sender" : sender,
      "text" : text,
      "imageUrl" : imageUrl,
      "audioUrl" : audioUrl,
      "videoUrl" : videoUrl,
      "seen" : seen,
      "createdon" : createdon,
      "date" : date,
      "messageId" : messageId,
    };
  }
}