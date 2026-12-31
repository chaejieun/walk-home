import SwiftUI
import WidgetKit

@main
struct WalkHomeWidgetBundle: WidgetBundle {
    var body: some Widget { WalkHomeWidget() }
}

struct WalkEntry: TimelineEntry {
    let date: Date
    let scene: WalkScene
}

struct WalkProvider: TimelineProvider {
    func placeholder(in context: Context) -> WalkEntry { entry(at: .now, settings: WorkSettings()) }

    func getSnapshot(in context: Context, completion: @escaping (WalkEntry) -> Void) {
        completion(entry(at: .now, settings: .load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WalkEntry>) -> Void) {
        let settings = WorkSettings.load()
        let entries = WalkScene.moments(from: .now, settings: settings).map { entry(at: $0, settings: settings) }
        completion(Timeline(entries: entries, policy: .atEnd))
    }

    private func entry(at date: Date, settings: WorkSettings) -> WalkEntry {
        WalkEntry(date: date, scene: WalkScene(date: date, settings: settings))
    }
}

struct WalkHomeWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "WalkHomeWidget", provider: WalkProvider()) { entry in
            WalkWidgetView(scene: entry.scene)
        }
        .configurationDisplayName("걸어서 퇴근")
        .description("퇴근할 때까지 지구를 걸어요. 직장인을 누르면 옷을 갈아입어요.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge, .accessoryCircular, .accessoryRectangular, .accessoryInline])
        .contentMarginsDisabled()
    }
}

struct WalkWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let scene: WalkScene

    var body: some View {
        switch family {
        case .accessoryCircular, .accessoryRectangular, .accessoryInline:
            LockScreenWidget(scene: scene, family: family).containerBackground(.clear, for: .widget)
        default:
            HomeScreenWidget(scene: scene, family: family)
        }
    }
}
