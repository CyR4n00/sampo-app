import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), moodCount: 0)
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), moodCount: 0)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let userDefaults = UserDefaults(suiteName: "group.com.example.myLifeOstApp")
        let count = userDefaults?.integer(forKey: "moodCount") ?? 0

        let entry = SimpleEntry(date: Date(), moodCount: count)
        let timeline = Timeline(entries: [entry], policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let moodCount: Int
}

struct MyLifeOSTWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        ZStack {
            Color(red: 0.95, green: 0.96, blue: 1.0) // パステル背景色
            VStack {
                // キャラクターの代わりのアイコン（SwiftUIのSF Symbolsで代用）
                Image(systemName: "face.smiling.fill")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundColor(Color(red: 0.61, green: 0.64, blue: 1.0)) // #9CA4FF

                Text("今日の記録: \(entry.moodCount)件")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
                    .padding(.top, 4)

                // アプリを開くためのダミーボタンUI
                Text("気分を記録")
                    .font(.caption2)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color(red: 0.54, green: 0.57, blue: 1.0)) // #8B93FF
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.top, 4)
            }
        }
    }
}

@main
struct MyLifeOSTWidget: Widget {
    let kind: String = "MyLifeOSTWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            MyLifeOSTWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("My Life OST")
        .description("ホーム画面からすぐに気分を記録しよう")
        .supportedFamilies([.systemSmall])
    }
}
