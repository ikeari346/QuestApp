import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _questsStorageKey = 'quests';

List<Map<String, dynamic>> _defaultQuests() {
  return [
    {"title": "水を飲む", "done": false},
    {"title": "ストレッチ", "done": false},
    {"title": "本を10分読む", "done": false},
  ];
}

List<Map<String, dynamic>> _parseQuests(String json) {
  final decoded = jsonDecode(json) as List<dynamic>;
  return decoded.map((entry) {
    final map = Map<String, dynamic>.from(entry as Map);
    return {
      'title': map['title'] as String,
      'done': map['done'] == true,
    };
  }).toList();
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> quests = _defaultQuests();
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    loadQuests();
  }

  Future<void> loadQuests() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_questsStorageKey);

    final loadedQuests = json == null ? _defaultQuests() : _parseQuests(json);

    if (!mounted) return;

    setState(() {
      quests
        ..clear()
        ..addAll(loadedQuests);
      _isLoaded = true;
    });
  }

  Future<void> saveQuests() async {
    if (!_isLoaded) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_questsStorageKey, jsonEncode(quests));
  }

  Future<void> addQuest() async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("クエスト追加"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "クエスト名",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("キャンセル"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, controller.text);
            },
            child: const Text("追加"),
          ),
        ],
      ),
    );

    if (result != null && result.trim().isNotEmpty) {
      setState(() {
        quests.add({
          "title": result.trim(),
          "done": false,
        });
      });

      await saveQuests();
    }
  }

  Future<void> toggleQuest(int index, bool? value) async {
    if (value == null) return;

    setState(() {
      quests[index]["done"] = value;
    });

    await saveQuests();
  }

  Future<void> editQuest(int index) async {
    final controller = TextEditingController(
      text: quests[index]["title"] as String,
    );

    final result = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("クエスト編集"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "クエスト名",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("キャンセル"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, controller.text);
            },
            child: const Text("保存"),
          ),
        ],
      ),
    );

    if (result != null && result.trim().isNotEmpty) {
      setState(() {
        quests[index]["title"] = result.trim();
      });

      await saveQuests();
    }
  }

  Future<void> deleteQuest(int index) async {
    setState(() {
      quests.removeAt(index);
    });

    await saveQuests();
  }

  @override
  Widget build(BuildContext context) {
    final completed = quests.where((q) => q["done"] == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("QuestApp"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addQuest,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: LinearProgressIndicator(
              value: quests.isEmpty ? 0 : completed / quests.length,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: quests.length,
              itemBuilder: (_, index) {
                return CheckboxListTile(
                  title: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => editQuest(index),
                    child: Text(quests[index]["title"] as String),
                  ),
                  secondary: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => deleteQuest(index),
                  ),
                  value: quests[index]["done"] as bool,
                  onChanged: (value) => toggleQuest(index, value),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
