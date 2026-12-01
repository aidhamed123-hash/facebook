import 'package:flutter/material.dart';

void main() {
  runApp(const FacebookApp());
}

const Color facebookBlue = Color(0xFF1877F2);
const Color backgroundColor = Color(0xFFF0F2F5);

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook Clone',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: facebookBlue,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// LOGIN SCREEN

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.facebook,
                  color: facebookBlue,
                  size: 100,
                ),
                const SizedBox(height: 15),
                const Text(
                  'facebook',
                  style: TextStyle(
                    color: facebookBlue,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                TextField(
                  decoration: InputDecoration(
                    hintText: 'Email or Phone Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: facebookBlue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Log In',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {},
                  child: const Text('Forgot Password?'),
                ),

                const SizedBox(height: 30),

                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Create New Account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    FeedPage(),
    Center(child: Text('Friends Page')),
    Center(child: Text('Videos Page')),
    Center(child: Text('Notifications Page')),
    Center(child: Text('Menu Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'facebook',
          style: TextStyle(
            color: facebookBlue,
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search,
              color: Colors.black,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.message,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: facebookBlue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video),
            label: 'Videos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menu',
          ),
        ],
      ),
    );
  }
}

// FEED PAGE

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // CREATE POST

        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: facebookBlue,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CreatePostScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Text(
                          "What's on your mind?",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  FeedAction(
                    icon: Icons.videocam,
                    color: Colors.red,
                    title: 'Live',
                  ),
                  FeedAction(
                    icon: Icons.photo,
                    color: Colors.green,
                    title: 'Photo',
                  ),
                  FeedAction(
                    icon: Icons.video_call,
                    color: Colors.purple,
                    title: 'Room',
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // STORIES

        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Stories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 170,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    StoryCard(
                      name: 'Create Story',
                      icon: Icons.add,
                    ),
                    StoryCard(name: 'Ahmed'),
                    StoryCard(name: 'Mohamed'),
                    StoryCard(name: 'Sara'),
                    StoryCard(name: 'Omar'),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // POSTS

        const PostCard(
          name: 'Ahmed Mohamed',
          time: '2 hours ago',
          text: 'Hello everyone! Welcome to my Facebook profile.',
          icon: Icons.person,
          likes: '120',
          comments: '25',
        ),

        const PostCard(
          name: 'Sara Ali',
          time: '5 hours ago',
          text: 'Beautiful day! Have a great time everyone.',
          icon: Icons.person,
          likes: '250',
          comments: '40',
        ),

        const PostCard(
          name: 'Mohamed Ali',
          time: 'Yesterday',
          text: 'Enjoying my new project with Flutter!',
          icon: Icons.person,
          likes: '90',
          comments: '15',
        ),
      ],
    );
  }
}

// FEED ACTION

class FeedAction extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;

  const FeedAction({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 5),
        Text(title),
      ],
    );
  }
}

// STORY CARD

class StoryCard extends StatelessWidget {
  final String name;
  final IconData? icon;

  const StoryCard({
    super.key,
    required this.name,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFDCE8F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              icon ?? Icons.person,
              size: 45,
              color: facebookBlue,
            ),
          ),
          if (icon != null)
            const Positioned(
              top: 10,
              left: 35,
              child: CircleAvatar(
                radius: 17,
                backgroundColor: facebookBlue,
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ),
          Positioned(
            bottom: 10,
            left: 8,
            child: Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// POST CARD

class PostCard extends StatelessWidget {
  final String name;
  final String time;
  final String text;
  final IconData icon;
  final String likes;
  final String comments;

  const PostCard({
    super.key,
    required this.name,
    required this.time,
    required this.text,
    required this.icon,
    required this.likes,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: facebookBlue,
                child: Icon(icon, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz),
            ],
          ),

          const SizedBox(height: 15),

          Text(
            text,
            style: const TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 20),

          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE4E6EB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.image,
              size: 65,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.thumb_up,
                color: facebookBlue,
                size: 18,
              ),
              const SizedBox(width: 5),
              Text(likes),
              const Spacer(),
              Text('$comments Comments'),
            ],
          ),

          const Divider(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.thumb_up_alt_outlined),
                label: const Text('Like'),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.comment_outlined),
                label: const Text('Comment'),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share_outlined),
                label: const Text('Share'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// CREATE POST SCREEN

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Create Post'),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Post created successfully!'),
                  ),
                );
                Navigator.pop(context);
              }
            },
            child: const Text(
              'POST',
              style: TextStyle(
                color: facebookBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Row(
              children: [
                CircleAvatar(
                  backgroundColor: facebookBlue,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                SizedBox(width: 10),
                Text(
                  'Your Name',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              maxLines: 8,
              decoration: const InputDecoration(
                hintText: "What's on your mind?",
                border: InputBorder.none,
              ),
            ),
            const Spacer(),
            const Divider(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.photo, color: Colors.green),
                Icon(Icons.person_add, color: facebookBlue),
                Icon(Icons.location_on, color: Colors.red),
                Icon(Icons.emoji_emotions, color: Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }
}