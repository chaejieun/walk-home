import XCTest
@testable import WalkHome

final class WalkSceneTests: XCTestCase {
    private let seoul = TimeZone(identifier: "Asia/Seoul")!

    private func date(_ text: String) -> Date {
        ISO8601DateFormatter().date(from: text.replacingOccurrences(of: " ", with: "T") + ":00+09:00")!
    }

    private func scene(_ text: String, _ settings: WorkSettings = WorkSettings()) -> WalkScene {
        WalkScene(date: date(text), settings: settings, timeZone: seoul)
    }

    func test올해_마지막_근무일() {
        let day = scene("2026-12-31 14:00")
        XCTAssertEqual(day.mode, .work)
        XCTAssertEqual(day.caption, "올해 마지막 퇴근까지")
        XCTAssertEqual(day.hat, .party)
        XCTAssertEqual(day.next, "새해 첫날 D-1")
    }

    func test새해_첫날은_쉰다() {
        let day = scene("2027-01-01 10:00")
        XCTAssertEqual(day.mode, .rest)
        XCTAssertEqual(day.headline, "쉬는 날")
        XCTAssertEqual(day.next, "출근 D-3")
        XCTAssertTrue(day.hasFireworks)
    }

    func test새해_첫_출근은_첫_근무일에만() {
        XCTAssertEqual(scene("2027-01-04 08:00").caption, "새해 첫 출근까지")
        XCTAssertEqual(scene("2027-01-04 10:00").caption, "새해 첫 퇴근까지")
        XCTAssertEqual(scene("2027-01-05 10:00").caption, "퇴근까지")
    }

    func test대체공휴일은_쉰다() {
        XCTAssertEqual(scene("2027-02-09 10:00").mode, .rest)
        XCTAssertEqual(scene("2027-07-19 10:00").mode, .rest)
        XCTAssertEqual(scene("2027-02-10 10:00").mode, .work)
    }

    func test공휴일에도_일하면_근무다() {
        var settings = WorkSettings()
        settings.restsOnHolidays = false
        XCTAssertEqual(scene("2027-03-01 10:00", settings).mode, .work)
    }

    func test퇴근이_가까우면_급해진다() {
        XCTAssertEqual(scene("2027-01-05 16:59").hurry, .none)
        XCTAssertEqual(scene("2027-01-05 17:00").hurry, .hour)
        XCTAssertEqual(scene("2027-01-05 17:50").hurry, .minutes)
        XCTAssertEqual(scene("2027-01-05 18:00").mode, .done)
        XCTAssertEqual(scene("2027-01-05 18:00").headline, "퇴근!!")
    }

    func test밤샘_근무() {
        var settings = WorkSettings()
        settings.startMinutes = 22 * 60
        settings.endMinutes = 7 * 60
        XCTAssertEqual(scene("2027-01-06 02:00", settings).mode, .work)
        XCTAssertEqual(scene("2027-01-06 02:00", settings).countdownEnd, date("2027-01-06 07:00"))
        XCTAssertEqual(scene("2027-01-06 10:00", settings).mode, .before)
        // 금요일 밤에 시작한 근무는 토요일 아침까지
        XCTAssertEqual(scene("2027-01-09 03:00", settings).mode, .work)
        XCTAssertEqual(scene("2027-01-09 12:00", settings).mode, .rest)
    }

    func test시계_글자() {
        XCTAssertEqual(WalkScene.clock(27_567, hurry: .none), "7:39:27")
        XCTAssertEqual(WalkScene.clock(2_663, hurry: .hour), "-44:23")
        XCTAssertEqual(WalkScene.clock(59, hurry: .minutes), "-0:59")
    }

    func test위젯_그림이_바뀌는_때() {
        let moments = WalkScene.moments(from: date("2027-01-05 09:20"), settings: WorkSettings(), timeZone: seoul)
        XCTAssertEqual(moments, moments.sorted())
        XCTAssertEqual(Set(moments).count, moments.count)
        XCTAssertLessThanOrEqual(moments.count, 20)
        for time in ["17:00", "17:50", "18:00"] { XCTAssertTrue(moments.contains(date("2027-01-05 \(time)"))) }
    }

    func test한_해_내내_멘트가_비지_않는다() {
        for hour in stride(from: 0, to: 365 * 24, by: 5) {
            let scene = WalkScene(date: date("2026-12-30 00:00").addingTimeInterval(Double(hour) * 3600), settings: WorkSettings(), timeZone: seoul)
            XCTAssertFalse(scene.saying.isEmpty)
            XCTAssertFalse(scene.saying.contains("{"))
            XCTAssertTrue((0...1).contains(scene.progress))
        }
    }

    func test요일과_시간대에_맞는_멘트() {
        // 2027-01-04는 월요일
        for day in 0..<5 {
            for hour in 9..<17 {
                let number = 368 + day
                let (line, _) = WalkScene.usualLines(weekday: day + 2, hour: hour, dayNumber: number, minutesIn: Double(hour - 9) * 60)
                let others = Lines.weekday.filter { $0.key != day + 2 }.values.flatMap { $0 }
                XCTAssertFalse(others.contains(line), "\(line)은 다른 요일 멘트")
                if hour != 9, hour != 10 { XCTAssertFalse(Lines.opening.contains(line)) }
                if !(11..<14).contains(hour) { XCTAssertFalse(Lines.lunch.contains(line)) }
                if !(14..<17).contains(hour) { XCTAssertFalse(Lines.afternoon.contains(line)) }
            }
        }
        let week = Set((0..<5).flatMap { day in (9..<17).map { WalkScene.usualLines(weekday: day + 2, hour: $0, dayNumber: 368 + day, minutesIn: Double($0 - 9) * 60).line } })
        XCTAssertGreaterThan(week.count, 30) // 한 주 40시간 동안 거의 겹치지 않는다
    }

    func test멘트는_말풍선에_들어간다() {
        let lines = Lines.weekday.values.flatMap { $0 } + Lines.opening + Lines.lunch + Lines.afternoon + Lines.officeTalk + Lines.anytime
        XCTAssertEqual(lines.count, 100)
        XCTAssertEqual(Set(lines).count, 100)
        for line in lines {
            let rows = line.split(separator: "\n")
            XCTAssertLessThanOrEqual(rows.count, 2)
            XCTAssertTrue(rows.allSatisfy { $0.count <= 13 }, line)
        }
    }

    func test그림_데이터가_온전하다() {
        XCTAssertEqual(EarthMap.cells.count, EarthMap.columns * EarthMap.rows)
        XCTAssertLessThan(EarthMap.cells.max() ?? 99, 11)
        XCTAssertTrue(Trip.all.allSatisfy { $0.countries.count == 21 })
        for outfit in Outfit.all.indices {
            for pose in [Worker.Pose.step, .stand, .swim, .sit, .done] {
                let worker = Worker(pose: pose, outfit: outfit, hat: .santa)
                XCTAssertGreaterThan(worker.rows.count, 16)
                XCTAssertTrue(worker.rows.allSatisfy { $0.count == Worker.columns })
            }
        }
    }

    func test도트_글꼴이_앱에_들어_있다() {
        XCTAssertNotNil(UIFont(name: "Galmuri11", size: 12))
    }

    func test설정을_저장하고_읽는다() throws {
        let name = "WalkSceneTests"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        XCTAssertEqual(WorkSettings.load(from: defaults), WorkSettings())
        var settings = WorkSettings()
        settings.startMinutes = 600
        settings.workdays = [1, 7]
        settings.outfit = 5
        settings.city = "파리"
        settings.save(to: defaults)
        XCTAssertEqual(WorkSettings.load(from: defaults), settings)
    }

    func test하루_미리보기는_쉬는_날이면_다음_근무일() {
        let now = date("2027-01-01 12:00")
        let preview = DayPreview(startedAt: now, settings: WorkSettings(), timeZone: seoul)
        XCTAssertEqual(preview.date(at: now), date("2027-01-04 09:00"))
        XCTAssertEqual(preview.date(at: now.addingTimeInterval(14)), date("2027-01-04 18:00"))
    }
}
