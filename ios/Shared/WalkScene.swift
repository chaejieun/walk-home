import Foundation

/// 한순간에 보이는 모든 것. 앱과 위젯은 이것만 보고 그린다
struct WalkScene: Equatable {
    enum Sky { case night, morning, day, late, red, done }
    enum Hurry: Int { case none, hour, minutes }

    let mode: WorkCalendar.Mode
    let hurry: Hurry
    /// 0 출근 ~ 1 퇴근. 40칸으로 끊어서 그림을 자주 다시 그리지 않는다
    let progress: Double
    /// 카운트다운이 끝나는 때. 쉬는 날과 퇴근 뒤엔 없다
    let countdownStart: Date?
    let countdownEnd: Date?
    let caption: String
    /// 카운트다운 대신 크게 보이는 말
    let headline: String?
    let saying: String
    let place: String
    let next: String?
    let trip: Trip
    let pose: Worker.Pose
    let outfit: Int
    let hat: Hat?
    let sky: Sky
    let isDark: Bool
    let hasFireworks: Bool

    init(date: Date, settings: WorkSettings, timeZone: TimeZone = .current) {
        let days = WorkCalendar(settings: settings, timeZone: timeZone)
        let shift = days.shift(at: date)
        let special = days.special(shift.day)
        let number = days.dayNumber(shift.day)
        let slot = Int(date.timeIntervalSince1970 / 3600)
        let hour = days.calendar.component(.hour, from: date)
        let left = shift.end.timeIntervalSince(date)
        let working = shift.mode == .work

        mode = shift.mode
        hurry = !working || left > 3600 ? .none : left > 600 ? .hour : .minutes
        trip = settings.city.flatMap(Trip.named) ?? Trip.all[abs(number) % Trip.all.count]
        switch shift.mode {
        case .work: progress = ((date.timeIntervalSince(shift.start) / shift.end.timeIntervalSince(shift.start)) * 40).rounded() / 40
        case .done: progress = 1
        case .before, .rest: progress = 0
        }

        switch shift.mode {
        case .work: (countdownStart, countdownEnd) = (shift.start, shift.end)
        case .before: (countdownStart, countdownEnd) = (days.day(date, offset: 0), shift.start)
        case .done, .rest: (countdownStart, countdownEnd) = (nil, nil)
        }

        switch shift.mode {
        case .work:
            caption = hurry == .minutes ? "진짜 곧 퇴근!!" : hurry == .hour ? "곧 퇴근!" : special?.caption ?? "퇴근까지"
            headline = nil
        case .before:
            caption = special == .firstWorkday ? "새해 첫 출근까지" : "출근까지"
            headline = nil
        case .done:
            caption = "오늘 근무 끝"
            headline = "퇴근!!"
        case .rest:
            caption = special?.name ?? "주말"
            headline = "쉬는 날"
        }

        let country = trip.country(at: progress)
        switch shift.mode {
        case .work: place = progress < 0.05 ? "서울 출발" : "\(country ?? "바다") 지나는 중"
        case .done: place = "\(trip.city) 도착"
        case .rest: place = "서울에서 쉬는 중"
        case .before: place = "오늘은 \(trip.city)까지"
        }

        if shift.mode == .rest {
            next = days.daysUntilWork(after: shift.day).map { "출근 D-\($0)" }
        } else {
            next = days.nextHoliday(after: shift.day).map { "\($0.name) D-\($0.days)" }
        }

        let usual = Self.usualLines(
            weekday: days.calendar.component(.weekday, from: shift.day), hour: hour, dayNumber: number,
            minutesIn: date.timeIntervalSince(shift.start) / 60)
        saying = Self.saying(
            mode: shift.mode, hurry: hurry, special: special, tomorrow: days.special(days.day(shift.day, offset: 1)),
            usual: usual, slot: slot, seed: slot + number, year: days.year(of: shift.day))

        switch shift.mode {
        case .done: pose = .done
        case .rest: pose = .sit
        case .before: pose = .stand
        case .work: pose = country == nil ? .swim : hour == 12 ? .sit : slot % 2 == 0 ? .step : .stand
        }
        outfit = settings.outfit
        hat = special?.hat

        let night = hour < 6 || hour >= 20
        sky = shift.mode == .done ? .done : hurry == .minutes ? .red : hurry == .hour ? .late : night ? .night : hour < 10 ? .morning : .day
        isDark = shift.mode == .done || night
        hasFireworks = shift.mode == .done || special == .newYear
    }

    /// 평소 멘트 하나. 요일, 시간대, 아무 때나 하는 말이 한 시간씩 돌아가며 나온다
    static func usualLines(weekday: Int, hour: Int, dayNumber: Int, minutesIn: Double) -> (line: String, isAnytime: Bool) {
        func pick(_ lines: [String], _ index: Int) -> String { lines[abs(index) % lines.count] }
        let turn = abs(hour + dayNumber) % 3
        let part = hour / 3
        if turn == 0, let lines = Lines.weekday[weekday] { return (pick(lines, dayNumber / 7 * 3 + part), false) }
        if turn == 1 {
            let lines = minutesIn < 90 ? Lines.opening : (11..<14).contains(hour) ? Lines.lunch : (14..<17).contains(hour) ? Lines.afternoon : Lines.officeTalk
            return (pick(lines, dayNumber + hour), false)
        }
        return (pick(Lines.anytime + Lines.work + Lines.officeTalk, dayNumber * 3 + part), true)
    }

    private static func saying(mode: WorkCalendar.Mode, hurry: Hurry, special: SpecialDay?, tomorrow: SpecialDay?, usual: (line: String, isAnytime: Bool), slot: Int, seed: Int, year: Int) -> String {
        var lines: [String]
        switch mode {
        case .done:
            lines = special?.endLines ?? []
            if lines.isEmpty { lines = Lines.done }
        case .rest:
            lines = special?.lines ?? []
            if tomorrow == .firstWorkday { lines = ["내일 새해 첫 출근...\n이불 밖은 위험해"] }
            if lines.isEmpty { lines = Lines.weekend }
        case .before, .work:
            if hurry == .minutes {
                lines = Lines.lastMinutes
            } else if hurry == .hour, special == nil || slot % 2 == 0 {
                lines = Lines.lastHour
            } else if let special {
                lines = special.lines
            } else if let tomorrow, tomorrow.off, usual.isAnytime {
                lines = ["내일 \(tomorrow.name)!\n오늘만 버티자"]
            } else {
                lines = [usual.line]
            }
        }
        return lines[abs(seed) % lines.count]
            .replacingOccurrences(of: "{year}", with: String(year))
            .replacingOccurrences(of: "{lastYear}", with: String(year - 1))
    }
}

extension WalkScene {
    /// 화면을 읽어 줄 때의 말
    var spoken: String {
        [caption, headline, place, saying.replacingOccurrences(of: "\n", with: " ")].compactMap { $0 }.joined(separator: ", ")
    }

    func remaining(at date: Date) -> TimeInterval? {
        countdownEnd.map { max(0, $0.timeIntervalSince(date)) }
    }

    /// 7:39:27, 마지막 1시간은 -44:23
    static func clock(_ seconds: TimeInterval, hurry: Hurry) -> String {
        let total = Int(seconds.rounded(.up))
        let (hours, minutes, rest) = (total / 3600, total / 60 % 60, total % 60)
        if hours > 0 { return String(format: "%d:%02d:%02d", hours, minutes, rest) }
        return (hurry == .none ? "" : "-") + String(format: "%d:%02d", minutes, rest)
    }

    /// 위젯 그림이 바뀌는 때. 한 시간마다, 그리고 하루의 고비마다
    static func moments(from now: Date, settings: WorkSettings, timeZone: TimeZone = .current) -> [Date] {
        let days = WorkCalendar(settings: settings, timeZone: timeZone)
        let limit = now.addingTimeInterval(12 * 3600)
        var moments = Set((1...12).compactMap { days.calendar.dateInterval(of: .hour, for: now)?.start.addingTimeInterval(Double($0) * 3600) })
        for offset in -1...1 {
            let day = days.day(now, offset: offset)
            moments.insert(day)
            guard !days.isFree(day) else { continue }
            let (start, end) = days.hours(of: day)
            moments.formUnion([start, end.addingTimeInterval(-3600), end.addingTimeInterval(-600), end])
        }
        return [now] + moments.filter { $0 > now && $0 <= limit }.sorted()
    }
}
