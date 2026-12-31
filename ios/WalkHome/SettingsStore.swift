import Observation
import WidgetKit

/// 앱 화면들이 함께 보는 설정. 바뀌면 저장하고 위젯에도 알린다
@Observable
final class SettingsStore {
    var settings: WorkSettings {
        didSet {
            guard settings != oldValue else { return }
            settings.save()
            WidgetCenter.shared.reloadAllTimelines()
        }
    }

    init(settings: WorkSettings = .load()) { self.settings = settings }

    /// 위젯에서 옷을 갈아입고 돌아왔을 때
    func reload() {
        let saved = WorkSettings.load()
        if saved != settings { settings = saved }
    }
}
