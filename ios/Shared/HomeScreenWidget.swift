import SwiftUI
import WidgetKit

/// 홈 화면 위젯. 테스트에서 그림으로 뽑아 볼 수 있게 Shared에 둔다
struct HomeScreenWidget: View {
    @Environment(\.widgetRenderingMode) private var renderingMode
    let scene: WalkScene
    let family: WidgetFamily

    var body: some View {
        // 색조·투명 홈 화면에서는 iOS가 배경을 떼어 내므로 흰색 농담으로 그린다
        let plain = renderingMode != .fullColor
        GeometryReader { proxy in
            let layout = Self.layout(family, proxy.size)
            ZStack(alignment: .topLeading) {
                WalkerView(scene: scene, layout: layout, mono: plain)
                texts(size: proxy.size, layout: layout, plain: plain)
                outfitButton(layout)
            }
        }
        .containerBackground(for: .widget) {
            GeometryReader { proxy in WorldView(scene: scene, layout: Self.layout(family, proxy.size)) }
        }
    }

    static func layout(_ family: WidgetFamily, _ size: CGSize) -> SceneLayout {
        switch family {
        case .systemSmall: .small(size)
        case .systemLarge: .large(size)
        default: .medium(size)
        }
    }

    @ViewBuilder
    private func texts(size: CGSize, layout: SceneLayout, plain: Bool) -> some View {
        let head = layout.foot.y - layout.workerHeight
        switch family {
        case .systemSmall:
            CountdownPanel(scene: scene, clockSize: 28, plain: plain)
                .padding(.horizontal, 14)
                .padding(.top, 13)
        case .systemLarge:
            CountdownPanel(scene: scene, captionSize: 15, clockSize: 42, plain: plain)
                .frame(width: size.width * 0.56)
                .padding([.leading, .top], 18)
            bubble(size: 15, width: size.width - 40, bottom: head, center: layout.foot.x, plain: plain)
            VStack(alignment: .leading, spacing: 4) {
                RoadBar(scene: scene)
                Text([scene.place, scene.next].compactMap { $0 }.joined(separator: " · "))
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(Color(hex: 0xDBE3FF))
                    .lineLimit(1)
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 16)
            .background(plain ? Color.white.opacity(0.15) : Color.panel.opacity(0.88))
            .frame(maxHeight: .infinity, alignment: .bottom)
        default:
            VStack(alignment: .leading, spacing: 6) {
                CountdownPanel(scene: scene, plain: plain)
                Spacer(minLength: 0)
                Chip(text: scene.place, plain: plain)
                if let next = scene.next { Chip(text: next, color: .sun, plain: plain) }
            }
            .frame(width: size.width * 0.42)
            .padding(.leading, 16)
            .padding(.vertical, 14)
            bubble(size: 13, width: (size.width - layout.foot.x) * 2 - 24, bottom: head, center: layout.foot.x, plain: plain)
        }
    }

    private func bubble(size: CGFloat, width: CGFloat, bottom: CGFloat, center: CGFloat, plain: Bool) -> some View {
        SpeechBubble(text: scene.saying, size: size, plain: plain)
            .frame(width: width, height: bottom - 12, alignment: .bottom)
            .offset(x: center - width / 2, y: 10)
    }

    private func outfitButton(_ layout: SceneLayout) -> some View {
        Button(intent: ChangeOutfitIntent()) {
            Color.clear.contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .frame(width: max(60, layout.workerPixel * 20), height: max(56, layout.workerHeight))
        .offset(x: layout.foot.x - max(60, layout.workerPixel * 20) / 2, y: layout.foot.y - max(56, layout.workerHeight))
        .accessibilityLabel("옷 갈아입기")
    }
}

/// 잠금 화면 위젯. iOS가 색을 빼므로 흰색 농담으로만 그린다
struct LockScreenWidget: View {
    let scene: WalkScene
    let family: WidgetFamily

    var body: some View {
        switch family {
        case .accessoryInline:
            HStack {
                if scene.countdownEnd != nil { Text(scene.mode == .work ? "퇴근까지" : "출근까지") }
                CountdownText(scene: scene)
            }
        case .accessoryRectangular:
            HStack(spacing: 7) {
                worker(pixel: 2.6)
                VStack(alignment: .leading, spacing: 1) {
                    Text(scene.caption).font(.system(size: 13, weight: .semibold, design: .rounded))
                    CountdownText(scene: scene).font(.system(size: 20, weight: .heavy, design: .rounded)).monospacedDigit()
                    if scene.mode == .work {
                        road
                    } else {
                        Text(scene.next ?? scene.place).font(.system(size: 12, design: .rounded)).opacity(0.7)
                    }
                }
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        default:
            ZStack {
                AccessoryWidgetBackground()
                VStack(spacing: 0) {
                    worker(pixel: 1.8)
                    CountdownText(scene: scene)
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .multilineTextAlignment(.center)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                        .frame(width: 44)
                }
            }
        }
    }

    private func worker(pixel: CGFloat) -> some View {
        let worker = Worker(pose: scene.pose, outfit: scene.outfit, hat: scene.hat)
        return Canvas { context, size in
            ScenePainter.paintWorker(context, worker: worker, foot: CGPoint(x: size.width / 2, y: size.height), pixel: pixel, facesLeft: scene.trip.headsWest, mono: true)
        }
        .frame(width: pixel * 14, height: pixel * CGFloat(worker.rows.count))
        .accessibilityHidden(true)
    }

    private var road: some View {
        HStack(spacing: 2) {
            ForEach(0..<12, id: \.self) { index in
                Rectangle().opacity(index < Int((scene.progress * 12).rounded()) ? 1 : 0.3).frame(width: 5, height: 5)
            }
        }
        .padding(.top, 2)
        .accessibilityLabel("오늘 걸은 길 \(Int(scene.progress * 100))퍼센트")
    }
}
