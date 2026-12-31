import SwiftUI

/// 하늘과 지구. 무거워서 장면이 바뀔 때만 다시 그린다
struct WorldView: View, Equatable {
    let scene: WalkScene
    let layout: SceneLayout

    nonisolated static func == (a: WorldView, b: WorldView) -> Bool {
        a.layout == b.layout && a.scene.progress == b.scene.progress && a.scene.trip == b.scene.trip
            && a.scene.sky == b.scene.sky && a.scene.isDark == b.scene.isDark && a.scene.mode == b.scene.mode
    }

    var body: some View {
        Canvas { context, size in
            ScenePainter.paintSky(context, size: size, scene: scene, pixel: layout.pixel)
            ScenePainter.paintGlobe(context, size: size, scene: scene, layout: layout)
        }
        .accessibilityHidden(true)
    }
}

/// 직장인과 반짝이
struct WalkerView: View {
    let scene: WalkScene
    let layout: SceneLayout
    var tick = 0
    var mono = false

    var body: some View {
        Canvas { context, size in
            var foot = layout.foot
            if !mono { ScenePainter.paintEffects(context, size: size, scene: scene, layout: layout, tick: tick) }
            if tick > 0 { foot.y -= hop }
            let worker = Worker(pose: pose, outfit: scene.outfit, hat: scene.hat)
            ScenePainter.paintWorker(context, worker: worker, foot: foot, pixel: layout.workerPixel, facesLeft: scene.trip.headsWest, mono: mono)
        }
        .accessibilityHidden(true)
    }

    /// 앱에서는 발을 번갈아 딛는다. 퇴근이 가까울수록 빨리
    private var pose: Worker.Pose {
        guard tick > 0, scene.pose == .step || scene.pose == .stand, scene.mode == .work else { return scene.pose }
        let beat = scene.hurry == .minutes ? tick : scene.hurry == .hour ? tick / 2 : tick / 3
        return beat % 2 == 0 ? .step : .stand
    }

    private var hop: CGFloat {
        let up = tick % 4 < 2
        switch scene.pose {
        case .swim: return tick % 8 < 4 ? layout.workerPixel / 2 : 0
        case .done: return up ? layout.workerPixel * 1.5 : 0
        default: return scene.hurry == .minutes && up ? layout.workerPixel : 0
        }
    }
}

/// 옷장에서 쓰는 서 있는 직장인 한 명
struct OutfitView: View {
    let outfit: Int
    var hat: Hat?

    var body: some View {
        Canvas { context, size in
            let s = min(size.width / 16, size.height / 18).rounded(.down)
            ScenePainter.paintWorker(context, worker: Worker(pose: .step, outfit: outfit, hat: hat), foot: CGPoint(x: size.width / 2, y: size.height - s), pixel: s, facesLeft: false)
        }
        .accessibilityHidden(true)
    }
}

/// 네 귀퉁이를 한 칸씩 깎은 네모
struct PixelBox: Shape {
    var step: CGFloat = 3

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + step, y: rect.minY))
        for point in [
            CGPoint(x: rect.maxX - step, y: rect.minY), CGPoint(x: rect.maxX - step, y: rect.minY + step),
            CGPoint(x: rect.maxX, y: rect.minY + step), CGPoint(x: rect.maxX, y: rect.maxY - step),
            CGPoint(x: rect.maxX - step, y: rect.maxY - step), CGPoint(x: rect.maxX - step, y: rect.maxY),
            CGPoint(x: rect.minX + step, y: rect.maxY), CGPoint(x: rect.minX + step, y: rect.maxY - step),
            CGPoint(x: rect.minX, y: rect.maxY - step), CGPoint(x: rect.minX, y: rect.minY + step),
            CGPoint(x: rect.minX + step, y: rect.minY + step),
        ] { path.addLine(to: point) }
        path.closeSubpath()
        return path
    }
}

extension Color {
    static let ink = Color(hex: 0x141A33)
    static let panel = Color(hex: 0x0B1230)
    static let sun = Color(hex: 0xFFD84A)
}

/// 남은 시간. 위젯에서는 iOS가 스스로 세고(clock이 nil), 앱에서는 앱이 센 글자를 받는다
struct CountdownText: View {
    let scene: WalkScene
    var clock: String?

    var body: some View {
        if let headline = scene.headline {
            Text(headline)
        } else if let clock {
            Text(clock)
        } else if let start = scene.countdownStart, let end = scene.countdownEnd {
            if scene.hurry == .none {
                Text(timerInterval: start...end, countsDown: true)
            } else {
                Text("-") + Text(timerInterval: start...end, countsDown: true)
            }
        }
    }
}

/// 왼쪽 위의 큰 칸. 평소 남색, 1시간 전 노란색, 10분 전 빨간색, 쉬는 날과 퇴근 뒤 초록색
struct CountdownPanel: View {
    let scene: WalkScene
    var clock: String?
    var captionSize: CGFloat = 13
    var clockSize: CGFloat = 32
    /// 색조 홈 화면에서는 칸을 옅게
    var plain = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(scene.caption)
                .font(.system(size: captionSize, weight: .semibold, design: .rounded))
            CountdownText(scene: scene, clock: clock)
                .font(.system(size: clockSize, weight: .heavy, design: .rounded))
                .monospacedDigit()
        }
        .lineLimit(1)
        .minimumScaleFactor(0.6)
        .foregroundStyle(plain ? .white : colors.text)
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            if plain {
                PixelBox().fill(.white.opacity(0.15))
            } else {
                PixelBox().fill(Color.ink.opacity(0.35)).offset(x: 2, y: 3)
                PixelBox().fill(colors.box)
            }
        }
    }

    private var colors: (box: Color, text: Color) {
        switch (scene.hurry, scene.mode) {
        case (.hour, _): (.sun, .ink)
        case (.minutes, _): (Color(hex: 0xCF2F22), .white)
        case (_, .rest), (_, .done): (Color(hex: 0x157A48), .white)
        default: (.panel, .white)
        }
    }
}

struct Chip: View {
    let text: String
    var color: Color = .white
    var size: CGFloat = 13
    var plain = false

    var body: some View {
        Text(text)
            .font(.system(size: size, weight: .bold, design: .rounded))
            .lineLimit(1)
            .minimumScaleFactor(0.7)
            .foregroundStyle(plain ? .white : color)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(PixelBox().fill(plain ? Color.white.opacity(0.15) : .panel))
    }
}

/// 말풍선. 꼬리가 아래 가운데에 있다
struct SpeechBubble: View {
    let text: String
    var size: CGFloat = 13
    var plain = false

    var body: some View {
        VStack(spacing: -1) {
            Text(text)
                .font(.system(size: size, weight: .semibold, design: .rounded))
                .multilineTextAlignment(.center)
                .lineLimit(3)
                .minimumScaleFactor(0.7)
                .foregroundStyle(plain ? .white : Color.ink)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background {
                    if plain {
                        PixelBox().fill(.white.opacity(0.15))
                    } else {
                        PixelBox().fill(Color.ink).padding(-2)
                        PixelBox(step: 2).fill(.white)
                    }
                }
            Rectangle()
                .fill(plain ? Color.white.opacity(0.15) : .white)
                .frame(width: 6, height: 5)
                .padding(.horizontal, 2)
                .padding(.bottom, 2)
                .background(plain ? Color.clear : .ink)
                .zIndex(plain ? 0 : 1)
        }
    }
}

/// 서울 ■■■□□□ 파리
struct RoadBar: View {
    let scene: WalkScene
    var size: CGFloat = 14

    var body: some View {
        HStack(spacing: 10) {
            Text("서울").foregroundStyle(.white)
            HStack(spacing: 2) {
                ForEach(0..<14, id: \.self) { index in
                    Rectangle()
                        .fill(index < Int((scene.progress * 14).rounded()) ? Color.sun : Color(hex: 0x46528A))
                        .frame(height: 6)
                }
            }
            Text(scene.trip.city).foregroundStyle(Color.sun)
        }
        .font(.system(size: size, weight: .bold, design: .rounded))
        .lineLimit(1)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("서울에서 \(scene.trip.city)까지 \(Int(scene.progress * 100))퍼센트")
    }
}
