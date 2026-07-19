# My Life OST - MVP Prototype

1日の感情を記録し、生成AIでその日の気分を反映した30秒のオリジナルOSTを生成するアプリのプロトタイプです。
パステルパープル基調の丸みのあるUIと、「とたけけ」風のアニメーションするキャラクターが特徴です。

## WindowsPCでの超簡単プレビュー起動 (Web版)

iPhone用のアプリ（.ipa）を作るにはクラウドサービス（Codemagic等）が必要ですが、**「とりあえず自分のPC画面でどんなUIか、キャラがどう動くか見てみたい！」**という場合は、Google Chromeを使ったWebプレビューが一番簡単です。

### 1. 必要なもの
* **Flutter SDK**: [公式サイト](https://docs.flutter.dev/get-started/install/windows) からダウンロードし、環境変数(Path)を設定してください。
* **Google Chrome**: 普段お使いのChromeブラウザ。
* **Gemini API Key**: [Google AI Studio](https://aistudio.google.com/) から無料で取得できます。

### 2. APIキーの設定
ソースコードに直接APIキーを書き込むことはセキュリティリスクになるため、起動用バッチファイルから環境変数として渡します。
フォルダの中にある **`run_web_test.bat`** をメモ帳などのテキストエディタで開き、最終行付近の `YOUR_GEMINI_API_KEY_HERE` 等を取得したキーに書き換えて保存してください。

```bat
call flutter run -d chrome --dart-define=GEMINI_API_KEY=YOUR_GEMINI_API_KEY_HERE --dart-define=MUSIC_API_KEY=YOUR_MUSIC_API_KEY_HERE
```

### 3. 起動バッチファイルの実行
書き換えた **`run_web_test.bat`** というファイルをダブルクリックしてください。
黒い画面（コマンドプロンプト）が立ち上がり、自動的にパッケージをダウンロードした後、**Chromeブラウザ上でアプリが起動**します！

*(※Webプレビュー版では、OSの機能を使う「Instagramシェア」や「ホームウィジェット」は動作しませんが、キャラクターの動きやOST生成のプロンプト出力は確認できます)*

---

## 本格的なiPhoneアプリの作り方 (Windowsユーザー向け)
完成したソースコードをiPhoneに入れるには、以下のステップを踏みます。
1. このソースコードを `GitHub` にアップロードする。
2. 無料のCI/CDサービス `Codemagic` に登録し、GitHubリポジトリを連携する。
3. Apple Developer Program（年間約1万円）に登録し、証明書を発行する。
4. Codemagic上でビルドボタンを押し、`.ipa`ファイル（iPhoneアプリの本体）を生成する。
5. `TestFlight` を使って、ご自身のiPhoneにインストールする。
