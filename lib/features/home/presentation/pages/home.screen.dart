//t2 Core Packages Imports
import 'dart:convert';

import 'package:ai_psychologist/core/Services/Id%20Generating/id_generating.service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../../Data/Model/App User/app_user.model.dart';
import '../../../../Data/Model/Chat/chat_message.dart';
import '../../../../Data/Model/Chat/sender_enum.dart';
import '../../../../Data/Repositories/chat_repo.dart';
import '../../../../Data/Repositories/user.repo.dart';
import '../../../../core/Services/Auth/auth.service.dart';
import '../../../../core/Services/Auth/src/Providers/auth_provider.dart';
import '../../../profile/presentation/pages/profile.screen.dart';
import '../widgets/typing_indicator.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports
class HomeScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AppUser? appUser;
  bool isLoading = true;
  bool isWaitingForResponse = false;

  final TextEditingController _controller = TextEditingController();
  List<ChatMessage?>? chatHistory = [];

  @override
  void initState() {
    super.initState();
    _initializeChat();
  }

  Future<void> _initializeChat() async {
    final userId = AuthService(
      authProvider: FirebaseAuthProvider(firebaseAuth: FirebaseAuth.instance),
    ).getCurrentUserId();

    if (userId == null) return;

    final fetchedUser = await AppUserRepo().readSingle(userId);
    final fetchedChat = await ChatRepo(userId).readAll(orderedBy: "timestamp");

    setState(() {
      appUser = fetchedUser;
      chatHistory = fetchedChat;
      isLoading = false;
    });
  }

  Future<void> sendMessage(String message) async {
    if (appUser == null) return;

    final userMessage = _buildMessage(message, Sender.user);
    await _saveMessage(userMessage);

    setState(() {
      chatHistory?.add(userMessage);
      isWaitingForResponse = true;
    });

    try {
      final response = await _sendToApi(message, appUser!.id);

      if (response.statusCode == 200) {
        final responseText = jsonDecode(response.body)['response'];
        final assistantMessage = _buildMessage(responseText, Sender.assistant);
        await _saveMessage(assistantMessage);

        setState(() {
          chatHistory?.add(assistantMessage);
        });
      } else {
        _addErrorMessage("Sorry, I could not respond.");
      }
    } catch (e) {
      _addErrorMessage("Something went wrong.");
    } finally {
      setState(() {
        isWaitingForResponse = false;
      });
    }
  }

  ChatMessage _buildMessage(String text, Sender sender) {
    return ChatMessage(
      id: IdGeneratingService.generate(),
      text: text,
      sender: sender,
      timestamp: DateTime.now(),
    );
  }

  Future<void> _saveMessage(ChatMessage message) async {
    await ChatRepo(appUser!.id).createSingle(message, itemId: message.id);
  }

  Future<http.Response> _sendToApi(String message, String sessionId) {
    final url = Uri.parse('http://10.0.2.2:9000/chat');
    return http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'message': message, 'session_id': sessionId}),
    );
  }

  void _addErrorMessage(String text) {
    final errorMsg = _buildMessage(text, Sender.assistant);
    setState(() {
      chatHistory?.add(errorMsg);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Welcome back 👋'),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: Icon(
              Icons.person_2_outlined,
              color: theme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const ProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                itemCount: isWaitingForResponse
                    ? (chatHistory?.length ?? 0) + 1
                    : (chatHistory?.length ?? 0),
                itemBuilder: (context, index) {
                  if (isWaitingForResponse && index == chatHistory!.length) {
                    return const Align(
                      alignment: Alignment.centerLeft,
                      child: TypingIndicator(),
                    );
                  }

                  final msg = chatHistory?[index];
                  final isUser = msg?.sender == Sender.user;

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!isUser)
                          const CircleAvatar(
                            radius: 16,
                            child: Icon(Icons.smart_toy, size: 16),
                          ),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            margin: EdgeInsets.only(
                              left: isUser ? 40 : 8,
                              right: isUser ? 8 : 40,
                            ),
                            decoration: BoxDecoration(
                              color: isUser ? Colors.blueAccent : Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(16),
                                topRight: const Radius.circular(16),
                                bottomLeft: Radius.circular(isUser ? 16 : 0),
                                bottomRight: Radius.circular(isUser ? 0 : 16),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 3,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              msg?.text ?? "",
                              style: TextStyle(
                                color: isUser ? Colors.white : Colors.black87,
                                fontSize: 16,
                              ),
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
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    sendMessage(value.trim());
                    _controller.clear();
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.blueAccent,
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: () {
                  final text = _controller.text.trim();
                  if (text.isNotEmpty) {
                    sendMessage(text);
                    _controller.clear();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
