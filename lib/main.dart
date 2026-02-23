import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KONEK Social Media',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.white,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// -----------------------------------------------------------------------------
// TIKTOK PLAYER (Placeholder with URL Launcher)
// -----------------------------------------------------------------------------
class TikTokPlayerPlaceholder extends StatelessWidget {
  final String url;
  const TikTokPlayerPlaceholder({super.key, required this.url});

  Future<void> _launchTikTok() async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchTikTok,
      child: Container(
        height: 300,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12),
          image: const DecorationImage(
            image: NetworkImage("https://cdn.pixabay.com/photo/2021/06/15/12/28/tiktok-6338429_1280.png"),
            fit: BoxFit.contain,
            opacity: 0.2,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.play_circle_fill, color: Colors.white, size: 70),
            SizedBox(height: 10),
            Text("Watch on TikTok", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// MAIN NAVIGATION SCREEN
// -----------------------------------------------------------------------------
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    ReelsPage(),
    ChatPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.video_collection_rounded), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline_rounded), label: 'Messages'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange[900],
        onTap: _onItemTapped,
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// HOME PAGE (FEED)
// -----------------------------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KONEK")),
      drawer: const AppDrawer(),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            children: [
              const SizedBox(height: 15),
              const StoriesBar(),
              const Divider(),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return PostWidget(post: posts[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// UI COMPONENTS
// -----------------------------------------------------------------------------

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("lismer.nadonza"),
            accountEmail: Text("lismer.nadonza@gmail.com"),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/me.jpg'),
            ),
            decoration: BoxDecoration(color: Colors.orange),
          ),
          ListTile(leading: const Icon(Icons.home), title: const Text("Home"), onTap: () => Navigator.pop(context)),
          ListTile(leading: const Icon(Icons.settings), title: const Text("Settings"), onTap: () => Navigator.pop(context)),
          ListTile(leading: const Icon(Icons.logout), title: const Text("Logout"), onTap: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}

class StoryAvatar extends StatelessWidget {
  final String username;
  final String imageUrl;
  const StoryAvatar({super.key, required this.username, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.orange,
            child: CircleAvatar(
              radius: 32,
              backgroundImage: imageUrl.startsWith('assets')
                  ? AssetImage(imageUrl) as ImageProvider
                  : NetworkImage(imageUrl),
            ),
          ),
          const SizedBox(height: 5),
          Text(username, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class StoriesBar extends StatelessWidget {
  const StoriesBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        itemBuilder: (context, index) => StoryAvatar(
          username: stories[index]['username']!,
          imageUrl: stories[index]['imageUrl']!,
        ),
      ),
    );
  }
}

class PostWidget extends StatelessWidget {
  final Map<String, dynamic> post;
  const PostWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              CircleAvatar(radius: 20, backgroundImage: NetworkImage(post["avatarUrl"])),
              const SizedBox(width: 10),
              Text(post["username"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ]),
            const SizedBox(height: 12),
            if (post["caption"] != null) Text(post["caption"]),
            const SizedBox(height: 8),

            // SELECT PLAYER BASED ON TYPE
            if (post["type"] == "video") YoutubePlayerWidget(videoUrl: post["content"]),
            if (post["type"] == "tiktok") TikTokPlayerPlaceholder(url: post["content"]),
            if (post["type"] == "image") Image.network(post["content"]),
            if (post["type"] == "text") Text(post["content"]),

            const Divider(),
            const Text("Replies:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...post["replies"].map<Widget>((reply) => Padding(
              padding: const EdgeInsets.only(left: 10, top: 4),
              child: Text("• $reply"),
            )).toList(),
          ],
        ),
      ),
    );
  }
}

class YoutubePlayerWidget extends StatefulWidget {
  final String videoUrl;
  const YoutubePlayerWidget({super.key, required this.videoUrl});

  @override
  State<YoutubePlayerWidget> createState() => _YoutubePlayerWidgetState();
}

class _YoutubePlayerWidgetState extends State<YoutubePlayerWidget> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(widget.videoUrl)!,
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayer(controller: _controller, showVideoProgressIndicator: true);
  }
}

// Simpleng page for reels
class ReelsPage extends StatelessWidget {
  const ReelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reels")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // If screen width > 600, use 3 columns, else use 1
          int crossAxisCount = constraints.maxWidth > 300 ? 2 : 1;

          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: 9 / 16, // Vertical video ratio
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: 12, // Placeholder count
            itemBuilder: (context, index) => Container(
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Icon(Icons.play_circle_outline, size: 50)),
            ),
          );
        },
      ),
    );
  }
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Messages")),
      body: const Center(child: Text("Chat Page")),
    );
  }
}

// -----------------------------------------------------------------------------
// DATA
// -----------------------------------------------------------------------------
const List<Map<String, String>> stories = [
  {'username': 'You', 'imageUrl': 'assets/me.jpg'},
  {'username': 'Kap Onin', 'imageUrl': 'https://assets.epuzzle.info/puzzle/158/484/original.jpg'},
  {'username': 'Doc. Ron', 'imageUrl': 'https://i.audiomack.com/markerenzreyes8/ba5a0a2d03.webp?width=1000&height=1000'},
];

final List<Map<String, dynamic>> posts = [
  {"type": "text", "username": "Doc. Ron", "avatarUrl": "https://i.audiomack.com/markerenzreyes8/ba5a0a2d03.webp?width=1000&height=1000", "content": "Triple B!", "replies": ["Badi!", "Bona.","80"]},
  {"type": "image", "username": "Arman Salon", "avatarUrl": "https://m.media-amazon.com/images/M/MV5BMTRkMzcyNDYtYWQzMC00MTU5LTkyYmMtMzA2ODg0YjMzY2Q5XkEyXkFqcGc@._V1_QL75_UY281_CR155,0,190,281_.jpg", "content": "https://images.gmanews.tv/webpics/2024/11/arman_salon_2024_11_17_12_54_04.jpg", "caption": "Two sides of me tuwing tag ulan?", "replies": ["Mimaaaaah!", "Maaa!"]},
  {
    "type": "tiktok",
    "username": "Kap Onin",
    "avatarUrl": "https://assets.epuzzle.info/puzzle/158/484/original.jpg",
    "content": "https://www.tiktok.com/@ninoashlyelamne/video/7399878987020766481",
    "caption": "Solid Kap vibes!",
    "replies": ["Lupet!", "Pa-shoutout!"]
  },
  {
    "type": "video",
    "username": "Kap Onin",
    "avatarUrl": "https://assets.epuzzle.info/puzzle/158/484/original.jpg",
    "content": "https://www.youtube.com/watch?v=g7_9zdSZ-UQ",
    "replies": ["Solid Kap","May bago nanaman akong walang natutunan"]
  },
];
