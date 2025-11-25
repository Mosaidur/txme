import 'package:flutter/material.dart';
import 'MessageScreen.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {

  /// ----- SAMPLE JSON DATA (Replace with your API) -----
  final List<Map<String, dynamic>> allChats = [
    {
      "id": 1,
      "name": "Help & Support",
      "avatar": "https://i.pravatar.cc/150?img=5",
      "lastMessage": "Hello, are you home?",
      "time": "5 min",
      "unseen": 3,
      "online": true
    },
    {
      "id": 2,
      "name": "Mike Mazowski",
      "avatar": "https://i.pravatar.cc/150?img=12",
      "lastMessage": "Check this out!",
      "time": "10 min",
      "unseen": 12,
      "online": false
    },
    {
      "id": 3,
      "name": "Sarah",
      "avatar": "https://i.pravatar.cc/150?img=4",
      "lastMessage": "Thanks!",
      "time": "1 hour",
      "unseen": 0,
      "online": true
    }
  ];

  /// This list changes when searching
  List<Map<String, dynamic>> filteredChats = [];

  @override
  void initState() {
    super.initState();
    filteredChats = allChats; // default show all
  }

  /// SEARCH FUNCTION
  void filterSearch(String query) {
    query = query.toLowerCase();

    setState(() {
      filteredChats = allChats.where((chat) {
        final name = chat["name"].toLowerCase();
        final lastMsg = chat["lastMessage"].toLowerCase();
        return name.contains(query) || lastMsg.contains(query);
      }).toList();
    });
  }

  void openChat(Map<String, dynamic> chat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MessageScreen(
          userId: chat["id"],
          name: chat["name"],
          avatar: chat["avatar"],
          online: chat["online"],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Chats",
          style: TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Column(
        children: [
          /// SEARCH BOX
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: filterSearch,   // <---- SEARCH WORKS HERE
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// CHAT LIST
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredChats.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final chat = filteredChats[index];

                return GestureDetector(
                  onTap: () => openChat(chat),
                  child: Row(
                    children: [
                      /// Avatar
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(chat["avatar"]),
                      ),

                      const SizedBox(width: 12),

                      /// Name + Message
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              chat["name"],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              chat["lastMessage"],
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      /// Time / Unseen Badge
                      chat["unseen"] == 0
                          ? Text(
                        chat["time"],
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      )
                          : Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade700,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          chat["unseen"] > 9
                              ? "9+"
                              : chat["unseen"].toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
