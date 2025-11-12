import 'comment.dart';   // <-- keep this if you created comment.dart

class Userpost {
  final String userImg;
  final String username;
  final String time;
  final String postcontent;
  final String posting;
  String numcomments;      // <-- NOT final any more
  String numshare;         // <-- NOT final (optional, but consistent)
  bool isLiked;
  List<Comment> comments;  // <-- mutable list of comments

  Userpost({
    required this.userImg,
    required this.username,
    required this.time,
    required this.postcontent,
    required this.posting,
    required this.numcomments,
    required this.numshare,
    required this.isLiked,
    this.comments = const [],   // default empty list
  });
}