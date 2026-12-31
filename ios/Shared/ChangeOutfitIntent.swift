import AppIntents
import WidgetKit

/// 위젯의 직장인을 누르면 다음 옷으로 갈아입는다
struct ChangeOutfitIntent: AppIntent {
    static let title: LocalizedStringResource = "옷 갈아입기"
    static let isDiscoverable = false

    func perform() async throws -> some IntentResult {
        var settings = WorkSettings.load()
        settings.outfit = (settings.outfit + 1) % Outfit.all.count
        settings.save()
        WidgetCenter.shared.reloadAllTimelines()
        return .result()
    }
}
