import SwiftUI
import WidgetKit
import XCTest
@testable import WalkHome

/// 화면을 그림 파일로 뽑는다. 맞고 틀림을 가리지 않고, 눈으로 볼 수 있게 남기기만 한다.
/// 위젯의 숫자는 iOS가 지금 시각으로 세므로 그림 속 시각과 다르다
@MainActor
final class SnapshotTests: XCTestCase {
    private let folder = URL(fileURLWithPath: "/tmp/walk-home-snapshots")
    private let seoul = TimeZone(identifier: "Asia/Seoul")!

    private func scene(_ text: String, outfit: Int = 0) -> (WalkScene, Date) {
        let date = ISO8601DateFormatter().date(from: text + ":00+09:00")!
        var settings = WorkSettings()
        settings.outfit = outfit
        return (WalkScene(date: date, settings: settings, timeZone: seoul), date)
    }

    private func save(_ view: some View, _ name: String, _ size: CGSize) throws {
        let renderer = ImageRenderer(content: view.frame(width: size.width, height: size.height).clipped().environment(\.colorScheme, .light))
        renderer.scale = 2
        let image = try XCTUnwrap(renderer.uiImage)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try XCTUnwrap(image.pngData()).write(to: folder.appendingPathComponent("\(name).png"))
    }

    func test그림_뽑기() throws {
        let moments = [("work", "2027-01-05T14:00", 2), ("hour", "2026-12-31T17:20", 3), ("minutes", "2027-01-05T17:55", 12), ("done", "2027-01-05T18:01", 9), ("rest", "2027-01-01T10:00", 5)]
        let phone = CGSize(width: 393, height: 852)
        for (name, time, outfit) in moments {
            let (scene, date) = scene(time, outfit: outfit)
            try save(WalkScreen(scene: scene, date: date, tick: 5), "app-\(name)", phone)
            for (family, label, size) in [
                (WidgetFamily.systemSmall, "small", CGSize(width: 170, height: 170)),
                (.systemMedium, "medium", CGSize(width: 364, height: 170)),
                (.systemLarge, "large", CGSize(width: 364, height: 382)),
            ] {
                let layout = HomeScreenWidget.layout(family, size)
                try save(ZStack {
                    WorldView(scene: scene, layout: layout)
                    HomeScreenWidget(scene: scene, family: family)
                }, "\(label)-\(name)", size)
            }
            try save(LockScreenWidget(scene: scene, family: .accessoryRectangular).foregroundStyle(.white).background(Color.panel), "lock-\(name)", CGSize(width: 172, height: 76))
        }
        try save(LazyVGrid(columns: Array(repeating: GridItem(), count: 4)) {
            ForEach(Outfit.all.indices, id: \.self) { OutfitView(outfit: $0).frame(height: 92) }
        }.background(Color(hex: 0xBFE3F5)), "outfits", CGSize(width: 393, height: 420))
    }
}
