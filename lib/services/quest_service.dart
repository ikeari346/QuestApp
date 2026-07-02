import '../models/quest.dart';

class QuestService {
  static List<Quest> loadSampleQuests() {
    return const [
      Quest(
        id: '1',
        title: '水を飲む',
      ),
      Quest(
        id: '2',
        title: 'ストレッチ',
      ),
      Quest(
        id: '3',
        title: '本を10分読む',
      ),
    ];
  }
}