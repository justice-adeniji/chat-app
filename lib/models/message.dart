class Message {
  final String senderID;
  final String senderEmail;
  final String recieverEmail;
  final String timestamp;
  final String message;

  Message({
    required this.senderID,
    required this.senderEmail,
    required this.recieverEmail,
    required this.timestamp,
    required this.message,
});

  Map<String, dynamic> toMap(){
    return {
      'senderID': senderID,
      'senderEmail':senderEmail,
      'recieverEmail':recieverEmail,
      'timestamp': timestamp,
      'message':message,
    };
  }
}