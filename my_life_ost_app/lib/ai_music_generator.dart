import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AiMusicGenerator {
  final String geminiApiKey;
  // Replace with actual Suno or Replicate API key
  final String musicApiKey;

  AiMusicGenerator({required this.geminiApiKey, required this.musicApiKey});

  /// 1. 感情リストからGeminiを使って音楽プロンプトを生成する
  Future<String> generateMusicPrompt(List<String> emotions) async {
    final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: geminiApiKey,
    );

    final prompt =
        """
あなたはプロの音楽プロデューサーです。
以下の1日の感情の変化リストをもとに、30秒のインストゥルメンタル楽曲（BGM）を生成するための、
AI音楽生成エンジン（例: Suno, MusicGen）向けの英語のプロンプトを作成してください。

【条件】
- 英語で出力すること
- 30秒の曲であることを考慮し、ジャンル、ムード、楽器構成、テンポ(BPM)、起承転結を簡潔に含めること
- 例: "Lo-fi hip hop, starts with a melancholic piano and slow beat, transitions into a warm and hopeful synthesizer melody at 15 seconds, BPM 80"

【今日の感情の変化】
${emotions.join(' -> ')}
""";

    final content = [Content.text(prompt)];
    final response = await model.generateContent(content);
    return response.text ?? "Lo-fi chill beat, piano, relaxing, 80 BPM";
  }

  /// 2. 生成したプロンプトを音楽生成APIに投げて音楽URLを取得する (モック)
  /// 実際にはここでSuno APIやReplicateのMusicGen APIを叩きます
  Future<String> generateMusic(String prompt) async {
    // TODO: ここに実際の音楽生成APIの呼び出し処理を実装する
    // 今回はテスト用としてモックのURLを返します
    await Future.delayed(const Duration(seconds: 3)); // 生成待ち時間のシミュレーション
    print("Music generation started with prompt: $prompt");
    return "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3";
  }
}
