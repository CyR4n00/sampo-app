import 'dart:io';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:home_widget/home_widget.dart'; // ホームウィジェット連携
import 'ai_music_generator.dart';
import 'video_generator.dart';
import 'character_widget.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // iOSのApp GroupのIDを設定 (SwiftUI側と合わせる)
  HomeWidget.setAppGroupId('group.com.example.myLifeOstApp');
  runApp(const MyLifeOstApp());
}

class MyLifeOstApp extends StatelessWidget {
  const MyLifeOstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Life OST',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9CA4FF),
          background: const Color(0xFFF4F6FF),
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8B93FF),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // --- 状態管理 ---
  List<String> todayEmotions = [];
  String _currentMood = 'neutral';

  String? generatedPrompt;
  String? generatedMusicUrl;
  File? generatedVideoFile;

  bool isGeneratingMusic = false;
  bool isGeneratingVideo = false;

  final aiGenerator = AiMusicGenerator(
    geminiApiKey: 'YOUR_GEMINI_API_KEY_HERE',
    musicApiKey: 'YOUR_MUSIC_API_KEY_HERE',
  );
  final videoGenerator = VideoGenerator();

  @override
  void initState() {
    super.initState();
    _updateWidget();
  }

  // --- ホームウィジェットへデータを送る処理 ---
  Future<void> _updateWidget() async {
    // 記録した気分の件数をiOSウィジェットに保存
    await HomeWidget.saveWidgetData<int>('moodCount', todayEmotions.length);
    // iOS側のWidgetを更新させる
    await HomeWidget.updateWidget(iOSName: 'MyLifeOSTWidget');
  }

  // --- アクション ---
  void addEmotion(String emotion, String moodCode) {
    setState(() {
      todayEmotions.add(emotion);
      _currentMood = moodCode;
    });

    // ウィジェットにも件数を反映
    _updateWidget();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _currentMood == moodCode) {
        setState(() => _currentMood = 'neutral');
      }
    });
  }

  Future<void> generateOST() async {
    if (todayEmotions.isEmpty) return;

    setState(() {
      isGeneratingMusic = true;
      _currentMood = 'happy';
      generatedMusicUrl = null;
      generatedVideoFile = null;
    });

    try {
      final prompt = await aiGenerator.generateMusicPrompt(todayEmotions);
      if (!mounted) return;
      setState(() => generatedPrompt = prompt);

      final musicUrl = await aiGenerator.generateMusic(prompt);
      if (!mounted) return;
      setState(() => generatedMusicUrl = musicUrl);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
      setState(() => _currentMood = 'sad');
    } finally {
      if (mounted) {
        setState(() {
          isGeneratingMusic = false;
          _currentMood = 'neutral';
        });
      }
    }
  }

  Future<void> createAndShareVideo() async {
    if (generatedMusicUrl == null) return;

    setState(() => isGeneratingVideo = true);

    try {
      final dummyImageUrl = "assets/default_background.jpg";
      final videoFile = await videoGenerator.generateVideo(
        generatedMusicUrl!,
        dummyImageUrl,
      );

      if (!mounted) return;
      setState(() => generatedVideoFile = videoFile);

      final xFile = XFile(videoFile.path);
      await Share.shareXFiles([xFile], text: '今日の私のOSTです。 #MyLifeOST');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      if (mounted) {
        setState(() => isGeneratingVideo = false);
      }
    }
  }

  Future<void> openMusicUrl() async {
    if (generatedMusicUrl == null) return;
    final url = Uri.parse(generatedMusicUrl!);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text(
          'My Life OST',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF5A62D6),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Center(child: AnimatedCharacter(mood: _currentMood)),
              const SizedBox(height: 16),

              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Text(
                    'やあ。今はどんな気分？',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5A62D6),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12.0,
                runSpacing: 12.0,
                children: [
                  _buildMoodButton('☀️ 爽やか', 'happy', const Color(0xFFFFF0B3)),
                  _buildMoodButton('😔 疲れた', 'sad', const Color(0xFFD4E4FF)),
                  _buildMoodButton('🍔 ハッピー', 'happy', const Color(0xFFFFD4D4)),
                  _buildMoodButton('😡 モヤモヤ', 'angry', const Color(0xFFFFC4E1)),
                  _buildMoodButton('✨ 最高', 'happy', const Color(0xFFE4D4FF)),
                ],
              ),
              const SizedBox(height: 30),

              if (todayEmotions.isNotEmpty) ...[
                const Text(
                  '今日の記録',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black45,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: todayEmotions.length,
                      separatorBuilder: (context, index) =>
                          const Divider(color: Color(0xFFF0F0F0)),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Text(
                            todayEmotions[index],
                            style: const TextStyle(
                              fontSize: 15,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ] else ...[
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.mood,
                              size: 48,
                              color: Colors.black26,
                              semanticLabel: '気分のアイコン',
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'まだ気分が記録されていません。\n上のボタンから今の気分を選んでみましょう！',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black45,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 20),

              if (isGeneratingMusic)
                const Center(
                  child: Column(
                    children: [
                      CircularProgressIndicator(
                        color: Color(0xFF8B93FF),
                        semanticsLabel: '曲を生成中',
                      ),
                      SizedBox(height: 16),
                      Text(
                        '曲を生成しています...\n（1日の思い出を編み込み中）',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                )
              else if (generatedMusicUrl != null) ...[
                Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.music_note_rounded,
                        size: 40,
                        color: Color(0xFF8B93FF),
                        semanticLabel: '音楽アイコン',
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '🎉 あなたのOSTが完成しました',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextButton.icon(
                            onPressed: openMusicUrl,
                            icon: const Icon(
                              Icons.play_circle_fill,
                              color: Color(0xFF8B93FF),
                              semanticLabel: '再生アイコン',
                            ),
                            label: const Text(
                              '聴く',
                              style: TextStyle(color: Color(0xFF8B93FF)),
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: isGeneratingVideo
                                ? null
                                : createAndShareVideo,
                            icon: isGeneratingVideo
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                      semanticsLabel: 'ビデオを作成中',
                                    ),
                                  )
                                : const Icon(
                                    Icons.ios_share,
                                    semanticLabel: 'シェアアイコン',
                                  ),
                            label: Text(isGeneratingVideo ? '作成中...' : 'シェア'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Tooltip(
                  message: todayEmotions.isEmpty
                      ? '気分を1つ以上記録するとOSTを作成できます'
                      : 'OSTを作成する',
                  child: ElevatedButton(
                    onPressed: todayEmotions.isNotEmpty ? generateOST : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: todayEmotions.isNotEmpty
                          ? const Color(0xFF8B93FF)
                          : Colors.grey.shade300,
                    ),
                    child: const Text(
                      '今日を締めくくる（OST生成）',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodButton(String text, String moodCode, Color bgColor) {
    return InkWell(
      onTap: () => addEmotion(text, moodCode),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF4A4A4A),
          ),
        ),
      ),
    );
  }
}
