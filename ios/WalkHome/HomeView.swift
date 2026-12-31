import SwiftUI

struct HomeView: View {
    @Environment(SettingsStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var sheet: Sheet?
    @State private var preview: DayPreview?

    private enum Sheet: String, Identifiable {
        case closet, settings
        var id: String { rawValue }
    }

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 8, paused: scenePhase != .active)) { timeline in
            let date = preview?.date(at: timeline.date) ?? timeline.date
            WalkScreen(
                scene: WalkScene(date: date, settings: store.settings), date: date,
                tick: reduceMotion ? 0 : Int(timeline.date.timeIntervalSinceReferenceDate * 8) % 240 + 1,
                isPreviewing: preview != nil,
                onPreview: { preview = preview == nil ? DayPreview(startedAt: .now, settings: store.settings) : nil },
                onCloset: { sheet = .closet },
                onSettings: { sheet = .settings }
            )
        }
        .task(id: preview) {
            guard preview != nil else { return }
            try? await Task.sleep(for: .seconds(DayPreview.length))
            if !Task.isCancelled { preview = nil }
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { store.reload() }
        }
        #if DEBUG
        .onAppear { // 화면을 찍을 때: 실행 인자 -sheet closet, -sheet settings
            if let name = UserDefaults.standard.string(forKey: "sheet") { sheet = Sheet(rawValue: name) }
        }
        #endif
        .sheet(item: $sheet) { sheet in
            switch sheet {
            case .closet: ClosetView()
            case .settings: SettingsView()
            }
        }
    }
}

/// 하루를 18초로 줄여 보여 준다. 쉬는 날이면 다음 근무일을 보여 준다
struct DayPreview: Equatable {
    static let length = 18.0

    private let startedAt: Date
    private let from: Date
    private let to: Date

    init(startedAt: Date, settings: WorkSettings, timeZone: TimeZone = .current) {
        self.startedAt = startedAt
        let days = WorkCalendar(settings: settings, timeZone: timeZone)
        let today = days.day(startedAt, offset: 0)
        let day = days.isFree(today) ? days.day(today, offset: days.daysUntilWork(after: today) ?? 0) : today
        let hours = days.hours(of: day)
        from = hours.start
        to = hours.end
    }

    /// 앞의 14초는 출근부터 퇴근까지, 뒤의 4초는 퇴근 축하
    func date(at now: Date) -> Date {
        let passed = max(0, now.timeIntervalSince(startedAt))
        if passed >= 14 { return to.addingTimeInterval(passed - 14) }
        return from.addingTimeInterval(to.timeIntervalSince(from) * passed / 14)
    }
}

/// 첫 화면의 그림. 시계도 저장소도 모르고 받은 장면만 보여 준다
struct WalkScreen: View {
    let scene: WalkScene
    let date: Date
    var tick = 0
    var isPreviewing = false
    var onPreview: () -> Void = {}
    var onCloset: () -> Void = {}
    var onSettings: () -> Void = {}

    var body: some View {
        ZStack {
            GeometryReader { proxy in
                let layout = SceneLayout.screen(proxy.size)
                WorldView(scene: scene, layout: layout).equatable()
                WalkerView(scene: scene, layout: layout, tick: tick)
                SpeechBubble(text: scene.saying, size: 17)
                    .frame(width: proxy.size.width - 48, height: layout.foot.y - layout.workerHeight - 8, alignment: .bottom)
                    .offset(x: 24)
            }
            .ignoresSafeArea()
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(scene.spoken)

            VStack(spacing: 12) {
                HStack(alignment: .top) {
                    CountdownPanel(scene: scene, clock: scene.remaining(at: date).map { WalkScene.clock($0, hurry: scene.hurry) }, captionSize: 17, clockSize: 46)
                        .frame(maxWidth: 236)
                    Spacer()
                    VStack(spacing: 10) {
                        PixelIconButton(symbol: "tshirt.fill", label: "옷장", action: onCloset)
                        PixelIconButton(symbol: "gearshape.fill", label: "설정", action: onSettings)
                    }
                }
                Spacer()
                card
            }
            .padding(16)
        }
    }

    private var card: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(scene.place).font(.system(size: 20, weight: .bold, design: .rounded))
                Spacer()
                Text("\(Int(Double(scene.trip.kilometers) * scene.progress).formatted())km")
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .monospacedDigit()
            }
            .foregroundStyle(.white)
            RoadBar(scene: scene, size: 15)
            HStack {
                if let next = scene.next {
                    Text(next).font(.system(size: 15, weight: .semibold, design: .rounded)).foregroundStyle(Color.sun)
                }
                Spacer()
                Button(isPreviewing ? "멈추기" : "하루 미리보기", action: onPreview)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.ink)
                    .padding(.horizontal, 14)
                    .frame(minHeight: 44)
                    .background(PixelBox().fill(Color.sun))
            }
        }
        .padding(16)
        .background(PixelBox(step: 4).fill(Color.panel.opacity(0.92)))
    }
}

struct PixelIconButton: View {
    let symbol: String
    let label: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 19, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(PixelBox().fill(Color.panel))
        }
        .accessibilityLabel(label)
    }
}
