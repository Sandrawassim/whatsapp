import 'package:flutter/material.dart';

void main() {
  runApp(const Whatsapp());
}

class Whatsapp extends StatelessWidget {
  final Color green = const Color(0xFF168C4B);
  final Color white = const Color(0xFFFFFFFF);
  final Color darkGrey = const Color(0xFF1F2C34);
  const Whatsapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/Whatsapp_BG.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: green,
              leading: const Padding(
                padding: EdgeInsets.all(8.0),
                child: ImageIcon(
                  AssetImage('assets/images/Vector (Stroke).png'),
                  color: Colors.white,
                  size: 16,
                ),
              ),
              title: Row(
                children: const [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage:
                    AssetImage('assets/images/Profile_Picture.png'),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'John Safwat',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: const ImageIcon(
                    AssetImage('assets/images/Phone.png'),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const ImageIcon(
                    AssetImage('assets/images/video.png'),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const ImageIcon(
                    AssetImage('assets/images/More-vertical.png'),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        _buildIncomingMessage(context, "Hello !"),
                        const SizedBox(height: 12),
                        _buildOutgoingMessage(context, "Hello !"),
                        const SizedBox(height: 12),
                        _buildIncomingMessage(
                          context,
                          "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
                        ),
                        const SizedBox(height: 12),
                        _buildImageMessage(
                          context,
                          'assets/images/Route.png',
                          'what a Great Content To learn Flutter',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildChatInputBar(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget for incoming message with screen-width restriction
  Widget _buildIncomingMessage(BuildContext context, String message) {
    double maxWidth = MediaQuery.of(context).size.width * 0.75;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: green,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(0),
              topRight: Radius.circular(16),
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget for outgoing message with screen-width restriction
  Widget _buildOutgoingMessage(BuildContext context, String message) {
    double maxWidth = MediaQuery.of(context).size.width * 0.75;
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: darkGrey,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(0),
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget for the Image message card + caption text together with max width constraint
  Widget _buildImageMessage(BuildContext context, String imagePath, String caption) {
    double maxWidth = MediaQuery.of(context).size.width * 0.75;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: green,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(0),
              topRight: Radius.circular(16),
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
                child: Text(
                  caption,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for the bottom text input and action icons
  Widget _buildChatInputBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white70, width: 1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                ImageIcon(
                  const AssetImage('assets/images/Camera.png'),
                  color: Colors.white.withOpacity(0.8),
                  size: 22,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Type a Message ...',
                      hintStyle: TextStyle(color: Colors.white60, fontSize: 14),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                ImageIcon(
                  const AssetImage('assets/images/Send.png'),
                  color: Colors.white.withOpacity(0.8),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: green,
          radius: 24,
          child: const ImageIcon(
            AssetImage('assets/images/Mic.png'),
            color: Colors.white,
            size: 20,
          ),
        ),
      ],
    );
  }
}