import 'package:flutter/material.dart';
import 'model/userdata.dart';
import 'model/widgets/mainheader.dart';
import 'model/widgets/infoheader.dart';
import 'model/widgets/friendlist.dart';
import 'model/widgets/postlist.dart';  // We'll update PostList below to support slivers
import 'model/userpost.dart';  // REQUIRED!
import 'model/widgets/profileview.dart';
class SocialMedia extends StatefulWidget {
  const SocialMedia({super.key});

  @override
  State<SocialMedia> createState() => _SocialMediaState();
}

class _SocialMediaState extends State<SocialMedia> {
  final UserData userdata = UserData();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Task 7_Erosido",  // Your custom text
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: CustomScrollView(  // Fixed: Use CustomScrollView for efficient nested scrolling
        slivers: [
          // Static content as SliverToBoxAdapter
          SliverToBoxAdapter(
            child: Column(
              children: [
                MainHeader(userData: userdata),
                InfoHeader(userData: userdata),
                FriendList(userData: userdata),
                const Padding(
                  padding: EdgeInsets.only(left: 8.0, top: 20),
                  child: Text('Posts', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          // Posts as SliverList (efficient, no shrinkWrap needed)
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final post = userdata.userList[index];
                return InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ProfileView(userPost: post)),
                  ),
                  child: _buildPostWidget(post),  // Extracted from PostList for reuse
                );
              },
              childCount: userdata.userList.length,
            ),
          ),
        ],
      ),
    );
  }

  // Extracted post builder from PostList (for sliver compatibility)
  Widget _buildPostWidget(Userpost p) {
    final _nameStyle = const TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          // Post Header
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: CircleAvatar(radius: 20, backgroundImage: AssetImage(p.userImg)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.username, style: _nameStyle),
                  Row(children: [Text(p.time), const Icon(Icons.people, size: 18)]),
                ],
              ),
            ],
          ),
          // Post Content
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(p.postcontent, style: _nameStyle),
          ),
          // Post Image
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Container(
              height: 350,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(p.posting), fit: BoxFit.cover),
              ),
            ),
          ),
          // Post Count
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('${p.numcomments} Comments'),
              const SizedBox(width: 20),
              Text('${p.numshare} Shares'),
            ],
          ),
          const Divider(),
          // Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: p.isLiked ? Colors.blue : Colors.grey),
                onPressed: () => setState(() => p.isLiked = !p.isLiked),
                icon: Icon(p.isLiked ? Icons.favorite : Icons.favorite_border),
                label: const Text('Like'),
              ),
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.grey),
                onPressed: () {},
                icon: const Icon(Icons.message),
                label: const Text('Comment'),
              ),
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.grey),
                onPressed: () {},
                icon: const Icon(Icons.share),
                label: const Text('Share'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}