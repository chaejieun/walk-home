import Foundation

/// 어느 날이 쉬는 날인지, 지금이 근무 중인지 계산한다
struct WorkCalendar {
    let settings: WorkSettings
    let calendar: Calendar

    init(settings: WorkSettings, timeZone: TimeZone = .current) {
        self.settings = settings
        // 기기 달력이 불기·일본력이어도 연도는 서기로 센다
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        self.calendar = calendar
    }

    enum Mode { case before, work, done, rest }

    struct Shift: Equatable {
        let mode: Mode
        let start: Date
        let end: Date
        /// 근무가 시작된 날 (밤샘 근무면 어제일 수 있다)
        let day: Date
    }

    func shift(at now: Date) -> Shift {
        // 자정을 넘기는 근무는 어제 시작한 것일 수 있다
        for offset in [-1, 0] {
            let day = self.day(now, offset: offset)
            let (start, end) = hours(of: day)
            if !isFree(day), start <= now, now < end {
                return Shift(mode: .work, start: start, end: end, day: day)
            }
        }
        let today = day(now, offset: 0)
        let (start, end) = hours(of: today)
        let mode: Mode = isFree(today) ? .rest : now < start ? .before : .done
        return Shift(mode: mode, start: start, end: end, day: today)
    }

    func hours(of day: Date) -> (start: Date, end: Date) {
        let start = time(settings.startMinutes, on: day)
        if settings.endMinutes > settings.startMinutes { return (start, time(settings.endMinutes, on: day)) }
        return (start, time(settings.endMinutes, on: self.day(day, offset: 1)))
    }

    /// 그날의 자정
    func day(_ date: Date, offset: Int) -> Date {
        let midnight = calendar.startOfDay(for: date)
        return calendar.date(byAdding: .day, value: offset, to: midnight) ?? midnight
    }

    func isFree(_ day: Date) -> Bool {
        if settings.restsOnHolidays, listed(day)?.off == true { return true }
        return !settings.workdays.contains(calendar.component(.weekday, from: day))
    }

    /// 그날의 기념일. 그 해의 첫 근무일은 "새해 첫 출근"
    func special(_ day: Date) -> SpecialDay? {
        isFirstWorkday(day) ? .firstWorkday : listed(day)
    }

    /// 앞으로 올 쉬는 기념일
    func nextHoliday(after day: Date) -> (name: String, days: Int)? {
        for days in 1..<200 {
            if let special = listed(self.day(day, offset: days)), special.off { return (special.name, days) }
        }
        return nil
    }

    func daysUntilWork(after day: Date) -> Int? {
        (1..<60).first { !isFree(self.day(day, offset: $0)) }
    }

    /// 날마다 하나씩 커지는 수. 도시와 멘트를 고를 때 쓴다
    func dayNumber(_ day: Date) -> Int {
        let first = DateComponents(calendar: calendar, year: 2026, month: 1, day: 1).date ?? day
        return calendar.dateComponents([.day], from: calendar.startOfDay(for: first), to: calendar.startOfDay(for: day)).day ?? 0
    }

    func year(of day: Date) -> Int { calendar.component(.year, from: day) }

    private func listed(_ day: Date) -> SpecialDay? {
        let parts = calendar.dateComponents([.year, .month, .day], from: day)
        let monthDay = "\(parts.month ?? 0)-\(parts.day ?? 0)"
        return SpecialDay.table["\(parts.year ?? 0)-\(monthDay)"] ?? SpecialDay.table[monthDay]
    }

    private func isFirstWorkday(_ day: Date) -> Bool {
        let parts = calendar.dateComponents([.month, .day], from: day)
        guard parts.month == 1, let number = parts.day, number < 9, !isFree(day) else { return false }
        return (1..<number).allSatisfy { isFree(self.day(day, offset: $0 - number)) }
    }

    private func time(_ minutes: Int, on day: Date) -> Date {
        calendar.date(bySettingHour: minutes / 60, minute: minutes % 60, second: 0, of: day) ?? day
    }
}
