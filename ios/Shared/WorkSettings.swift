import Foundation

/// 이용자가 고른 것. 앱과 위젯이 앱 그룹 안에서 같이 읽는다. 기기 밖으로 보내지 않는다
struct WorkSettings: Equatable {
    /// 자정부터 센 분
    var startMinutes = 9 * 60
    var endMinutes = 18 * 60
    /// 일하는 요일 (1 일요일 ~ 7 토요일)
    var workdays: Set<Int> = [2, 3, 4, 5, 6]
    var restsOnHolidays = true
    var outfit = 0
    /// 비어 있으면 매일 다른 도시
    var city: String?

    static let appGroup = "group.com.chae.WalkHome"
    static var sharedDefaults: UserDefaults { UserDefaults(suiteName: appGroup) ?? .standard }

    private enum Key {
        static let start = "startMinutes"
        static let end = "endMinutes"
        static let workdays = "workdays"
        static let holidays = "restsOnHolidays"
        static let outfit = "outfit"
        static let city = "city"
    }

    static func load(from defaults: UserDefaults = sharedDefaults) -> WorkSettings {
        var settings = WorkSettings()
        if let value = defaults.object(forKey: Key.start) as? Int, (0..<1440).contains(value) { settings.startMinutes = value }
        if let value = defaults.object(forKey: Key.end) as? Int, (0..<1440).contains(value) { settings.endMinutes = value }
        if let value = defaults.array(forKey: Key.workdays) as? [Int] { settings.workdays = Set(value.filter { (1...7).contains($0) }) }
        if let value = defaults.object(forKey: Key.holidays) as? Bool { settings.restsOnHolidays = value }
        if let value = defaults.object(forKey: Key.outfit) as? Int, Outfit.all.indices.contains(value) { settings.outfit = value }
        if let value = defaults.string(forKey: Key.city), Trip.named(value) != nil { settings.city = value }
        return settings
    }

    func save(to defaults: UserDefaults = sharedDefaults) {
        defaults.set(startMinutes, forKey: Key.start)
        defaults.set(endMinutes, forKey: Key.end)
        defaults.set(workdays.sorted(), forKey: Key.workdays)
        defaults.set(restsOnHolidays, forKey: Key.holidays)
        defaults.set(outfit, forKey: Key.outfit)
        if let city { defaults.set(city, forKey: Key.city) } else { defaults.removeObject(forKey: Key.city) }
    }
}
