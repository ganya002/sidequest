import SwiftUI
import WidgetKit
struct Entry: TimelineEntry { let date = Date.now }
struct Empty: TimelineProvider {
    func placeholder(in context: Context) -> Entry { Entry() }
    func getSnapshot(in context: Context, completion: @escaping (Entry) -> Void) { completion(Entry()) }
    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> Void) { completion(Timeline(entries: [Entry()], policy: .never)) }
}
@main struct SignerIsland: Widget {
    var body: some WidgetConfiguration { StaticConfiguration(kind: "signer", provider: Empty()) { _ in Text("").containerBackground(.clear, for: .widget) } }
}
