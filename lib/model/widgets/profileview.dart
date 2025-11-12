import 'package:flutter/material.dart';
import '../userdata.dart';
import '../userpost.dart';
import '../comment.dart';  // New import

class ProfileView extends StatefulWidget {
  final Userpost userPost;
  const ProfileView({super.key, required this.userPost});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final UserData userData = UserData();
  final TextEditingController _commentController = TextEditingController();

  final _nameStyle = const TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
  final _boldStyle = const TextStyle(fontWeight: FontWeight.bold, fontSize: 16);

  // Hardcoded current user (extend with auth)
  final String currentUserName = "Wendyll Erosido";
  final String currentUserImg = "assets/person2.jpg";

  void _addComment() {
  final text = _commentController.text.trim();
  if (text.isEmpty) return;

  setState(() {
    final now = DateTime.now();
    final timeAgo = _formatTimeAgo(now);

    widget.userPost.comments.add(Comment(
      commenterImg: currentUserImg,
      commenterName: currentUserName,
      commenterTime: timeAgo,
      content: text,
    ));

    // ---- THIS LINE NOW WORKS ----
    final current = int.tryParse(widget.userPost.numcomments) ?? 0;
    widget.userPost.numcomments = (current + 1).toString();

    _commentController.clear();
  });
}

  String _formatTimeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 1) return "Just now";
    if (diff.inHours < 1) return "${diff.inMinutes}m ago";
    if (diff.inDays < 1) return "${diff.inHours}h ago";
    return "${diff.inDays}d ago";
  }

  Widget _userLine() => Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CircleAvatar(radius: 20, backgroundImage: AssetImage(widget.userPost.userImg)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.userPost.username, style: _nameStyle),
              const SizedBox(height: 5),
              Row(children: [
                Text(widget.userPost.time),
                const Text(' • '),
                const Icon(Icons.group, size: 15, color: Colors.grey),
              ]),
            ],
          ),
        ],
      );

  Widget _postImage() => Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.userPost.postcontent),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(widget.userPost.posting, width: double.infinity, fit: BoxFit.cover),
            ),
          ],
        ),
      );

  Widget _buttons() => Column(
        children: [
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  style: TextButton.styleFrom(
                      foregroundColor: widget.userPost.isLiked ? Colors.blue : Colors.grey),
                  onPressed: () => setState(() => widget.userPost.isLiked = !widget.userPost.isLiked),
                  icon: Icon(widget.userPost.isLiked ? Icons.favorite : Icons.favorite_border),
                  label: Text(widget.userPost.numcomments),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  onPressed: () {},  // Already handled in UI
                  icon: const Icon(Icons.chat_bubble, size: 20),
                  label: const Text('Comment'),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  onPressed: () {},
                  icon: const Icon(Icons.share, size: 20),
                  label: const Text('Share'),
                ),
              ],
            ),
          ),
        ],
      );

  Widget _commenters() => Column(
        children: [
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(children: [Text('${widget.userPost.numshare} shares', style: _boldStyle)]),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Text('All comments', style: _boldStyle),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ],
      );

  Widget _commentItem(Comment c) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(radius: 15, backgroundImage: AssetImage(c.commenterImg)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.commenterName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(c.content, style: const TextStyle(fontSize: 16)),
                  Text(c.commenterTime, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _commentsList() => widget.userPost.comments.isEmpty
      ? const Padding(
          padding: EdgeInsets.all(20),
          child: Text('No comments yet. Be the first!'),
        )
      : ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.userPost.comments.length,
          itemBuilder: (context, index) {
            final comment = widget.userPost.comments.reversed.toList()[index];  // Newest first
            return _commentItem(comment);
          },
        );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _userLine(),
          _postImage(),
          _buttons(),
          _commenters(),
          // New: Dynamic comments list
          _commentsList(),
          // New: Add comment input
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: const InputDecoration(
                      hintText: 'Add a comment...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    ),
                    onSubmitted: (_) => _addComment(),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: _addComment,
                  icon: const Icon(Icons.send, color: Colors.blue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }
}