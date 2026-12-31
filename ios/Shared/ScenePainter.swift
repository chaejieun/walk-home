import SwiftUI

/// 지구와 직장인을 어디에 얼마나 크게 놓을지
struct SceneLayout: Equatable {
    var center: CGPoint
    var radius: CGFloat
    /// 지구 한 칸의 크기
    var pixel: CGFloat
    /// 직장인 한 칸의 크기
    var workerPixel: CGFloat

    static let tilt = 0.5

    /// 직장인의 발이 닿는 자리
    var foot: CGPoint {
        CGPoint(x: center.x, y: center.y - cos(Self.tilt) * radius + pixel * 2.4)
    }

    /// 모자까지 넣은 키
    var workerHeight: CGFloat { workerPixel * 21 }

    static func small(_ size: CGSize) -> SceneLayout {
        let k = size.height / 162
        return SceneLayout(center: CGPoint(x: size.width / 2, y: 202 * k), radius: 84 * k, pixel: 2.5 * k, workerPixel: 2.4 * k)
    }

    static func medium(_ size: CGSize) -> SceneLayout {
        let k = size.height / 162
        return SceneLayout(center: CGPoint(x: size.width - 90 * k, y: 222 * k), radius: 104 * k, pixel: 2.5 * k, workerPixel: 2.4 * k)
    }

    static func large(_ size: CGSize) -> SceneLayout {
        let k = size.width / 342
        return SceneLayout(center: CGPoint(x: size.width / 2, y: size.height + 56 * k), radius: 196 * k, pixel: 3 * k, workerPixel: 4 * k)
    }

    /// 앱 첫 화면
    static func screen(_ size: CGSize) -> SceneLayout {
        let radius = max(size.width * 0.72, 240)
        return SceneLayout(center: CGPoint(x: size.width / 2, y: size.height * 0.62 + cos(tilt) * radius), radius: radius, pixel: 4, workerPixel: max(5, size.width / 66))
    }
}

/// 픽셀 그림을 그리는 붓. 상태가 없고 WalkScene만 본다
enum ScenePainter {
    // MARK: 하늘

    static func skyColors(_ sky: WalkScene.Sky) -> [Color] {
        let hexes: [UInt32]
        switch sky {
        case .night: hexes = [0x0D1436, 0x1B2657, 0x33407C]
        case .morning: hexes = [0x2F7FC4, 0x69B3E6, 0xBFE3F5]
        case .day: hexes = [0x1F73B8, 0x4EA2D9, 0x93CDEE]
        case .late: hexes = [0x3B3F86, 0xA45A86, 0xF0935A]
        case .red: hexes = [0x4A2A68, 0xC04A5C, 0xFFB04F]
        case .done: hexes = [0x141A44, 0x41316F, 0x8D4B80]
        }
        return hexes.map { Color(hex: $0) }
    }

    static func paintSky(_ context: GraphicsContext, size: CGSize, scene: WalkScene, pixel s: CGFloat) {
        context.fill(
            Path(CGRect(origin: .zero, size: size)),
            with: .linearGradient(Gradient(colors: skyColors(scene.sky)), startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height))
        )
        if scene.isDark {
            var random = PixelRandom(seed: 7)
            var stars = Path(), gold = Path()
            for index in 0..<Int(size.width * size.height / 1500) {
                let x = snap(random.next() * size.width, s), y = snap(random.next() * size.height * 0.8, s)
                let star = CGRect(x: x, y: y, width: s, height: s)
                if index % 5 == 0 { gold.addRect(star) } else { stars.addRect(star) }
            }
            context.fill(stars, with: .color(.white.opacity(0.7)))
            context.fill(gold, with: .color(Color(hex: 0xFFD84A)))
        } else {
            for (x, y, scale) in [(0.52, 0.1, 1.0), (0.93, 0.34, 0.8), (0.08, 0.62, 0.9)] {
                let unit = s * 1.3 * scale
                let origin = CGPoint(x: x * size.width, y: y * size.height)
                var cloud = Path()
                cloud.addRect(CGRect(x: origin.x, y: origin.y, width: 13 * unit, height: 3 * unit))
                cloud.addRect(CGRect(x: origin.x + 3 * unit, y: origin.y - 2 * unit, width: 6 * unit, height: 2 * unit))
                context.fill(cloud, with: .color(.white.opacity(0.5)))
            }
        }
    }

    // MARK: 지구

    private static let earthColors: [UInt32] = [
        0xFFFFFF, 0xCFE4F5, 0xE8C37A, 0x8FAE52, 0x3F8FE0, 0x3580D4, 0x2B70C6, 0x2463B8, 0x1F58AA, 0x1B4F9D, 0x4F9A4A,
    ]

    /// 지금 있는 곳이 위쪽에 오도록 돌린 지구를 칸으로 그린다
    static func paintGlobe(_ context: GraphicsContext, size: CGSize, scene: WalkScene, layout: SceneLayout) {
        let (center, radius, s) = (layout.center, Double(layout.radius), Double(layout.pixel))
        let route = Route(from: Trip.seoul, to: (scene.trip.latitude, scene.trip.longitude))
        let axes = route.axes(at: scene.progress, headsWest: scene.trip.headsWest, tilt: SceneLayout.tilt)
        let steps = Int((radius / s).rounded(.up))
        var paths: [Int: Path] = [:] // 색 번호 × 3 + 어두운 정도

        for j in -steps...steps {
            let y = -(Double(j) + 0.5) * s / radius
            let top = Double(center.y) + Double(j) * s
            if y * y >= 1 || top > Double(size.height) || top + s < 0 { continue }
            var run = -1
            var from = -steps
            for i in -steps...(steps + 1) {
                let x = (Double(i) + 0.5) * s / radius
                let rest = 1 - x * x - y * y
                var key = -1
                if rest > 0 {
                    let z = rest.squareRoot()
                    let point = axes.right * x + axes.up * y + axes.toward * z
                    let row = min(89, max(0, Int((90 - asin(min(1, max(-1, point.z))) * 180 / .pi) / 2)))
                    let column = Int((atan2(point.y, point.x) * 180 / .pi + 180) / 2) % 180
                    let light = z * 0.55 + y * 0.5 + (scene.trip.headsWest ? -x : x) * 0.28 + ((i + j) % 2 == 0 ? -0.05 : 0.05)
                    key = Int(EarthMap.cells[row * EarthMap.columns + column]) * 3 + (light > 0.52 ? 0 : light > 0.2 ? 1 : 2)
                }
                if key != run {
                    if run >= 0 {
                        paths[run, default: Path()].addRect(CGRect(x: Double(center.x) + Double(from) * s, y: top, width: Double(i - from) * s + 0.2, height: s + 0.2))
                    }
                    run = key
                    from = i
                }
            }
        }

        let halo = layout.radius + layout.pixel * 1.6
        context.fill(Path(ellipseIn: CGRect(x: center.x - halo, y: center.y - halo, width: halo * 2, height: halo * 2)), with: .color(Color(hex: 0xBEE2FF).opacity(0.25)))
        for (key, path) in paths {
            let shade = [1, 0.8, 0.6][key % 3] * (scene.isDark ? 0.62 : 1)
            context.fill(path, with: .color(Color(hex: earthColors[key / 3].scaled(shade))))
        }

        guard scene.mode == .work else { return }
        // 걸어온 길은 노란색, 남은 길은 흰 점선
        let count = max(2, Int((route.angle * radius / s * 1.1).rounded(.up)))
        var walked = Path(), ahead = Path()
        for index in 0...count {
            let t = Double(index) / Double(count)
            let point = route.point(at: t)
            guard point.dot(axes.toward) > 0.02 else { continue }
            let x = Double(center.x) + (point.dot(axes.right) * radius / s).rounded() * s
            let y = Double(center.y) - (point.dot(axes.up) * radius / s).rounded() * s
            if t <= scene.progress {
                walked.addRect(CGRect(x: x - s / 4, y: y - s / 4, width: s * 1.5, height: s * 1.5))
            } else if index % 4 < 2 {
                ahead.addRect(CGRect(x: x, y: y, width: s, height: s))
            }
        }
        context.fill(walked, with: .color(Color(hex: 0xFFD84A)))
        context.fill(ahead, with: .color(.white))
    }

    // MARK: 직장인

    /// 발이 foot에 닿게 그린다. mono면 색 없이 흰색 농담으로 (잠금 화면, 색조 홈 화면)
    static func paintWorker(_ context: GraphicsContext, worker: Worker, foot: CGPoint, pixel s: CGFloat, facesLeft: Bool, mono: Bool = false) {
        let rows = worker.rows
        let last = Worker.columns - 1
        func cell(_ x: Int, _ y: Int) -> UInt32? {
            guard rows.indices.contains(y), (0...last).contains(x) else { return nil }
            // 색이 없으면 옷과 튜브가 뭉쳐 보여서 그 사이 한 줄을 비운다
            if mono, worker.isSwimming, y == rows.count - 4 { return nil }
            return rows[y][facesLeft ? last - x : x]
        }
        var paths: [UInt32: Path] = [:]
        for y in -1...rows.count {
            for x in -1...(last + 1) {
                var color = cell(x, y)
                if color == nil, !mono, [cell(x - 1, y), cell(x + 1, y), cell(x, y - 1), cell(x, y + 1)].contains(where: { $0 != nil }) {
                    color = Worker.ink
                }
                guard let color else { continue }
                paths[color, default: Path()].addRect(CGRect(
                    x: foot.x + CGFloat(x - 7) * s, y: foot.y + CGFloat(y - rows.count) * s, width: s + 0.15, height: s + 0.15))
            }
        }
        for (color, path) in paths {
            if mono {
                if color == Worker.ink { continue } // 눈은 비워 둔다
                let opacity = color == Worker.skin ? 1 : color == Worker.ring ? 0.25 : color == worker.hair || color.luminance < 0.35 ? 0.35 : 0.45 + 0.45 * color.luminance
                context.fill(path, with: .color(.white.opacity(opacity)))
            } else {
                context.fill(path, with: .color(Color(hex: color)))
            }
        }
    }

    // MARK: 반짝이

    private static let confetti: [UInt32] = [0xFFD84A, 0xFF7A8A, 0x7AD7FF, 0x8CF29B, 0xF79AE0]

    /// tick은 앱에서만 바뀐다. 위젯은 0으로 멈춘 그림
    static func paintEffects(_ context: GraphicsContext, size: CGSize, scene: WalkScene, layout: SceneLayout, tick: Int = 0) {
        let s = layout.pixel
        if scene.hasFireworks {
            for (index, spot) in [(0.16, 0.5), (0.86, 0.2), (0.92, 0.62), (0.5, 0.12)].enumerated() {
                let age = (tick + index * 3 + 8) % 12
                if tick > 0, age > 9 { continue }
                let reach = tick > 0 ? min(4, age / 2 + 1) : 4
                for ring in 1...reach {
                    var path = Path()
                    for ray in 0..<8 {
                        let angle = Double(ray) * .pi / 4
                        path.addRect(CGRect(
                            x: snap(spot.0 * size.width + cos(angle) * Double(ring) * s * 2.1, s),
                            y: snap(spot.1 * size.height + sin(angle) * Double(ring) * s * 2.1, s), width: s, height: s))
                    }
                    context.fill(path, with: .color(ring > 3 ? .white : Color(hex: confetti[(index + ring / 2) % 5])))
                }
            }
        }
        guard scene.hurry != .none else { return }
        let rushing = scene.hurry == .minutes
        var random = PixelRandom(seed: UInt64(3 + tick / 2))
        for index in 0..<(rushing ? 34 : 16) {
            let angle = random.next() * 2 * .pi, reach = s * (11 + random.next() * 9)
            let color: UInt32 = rushing ? confetti[index % 2] : index % 3 == 0 ? 0xFFFFFF : 0xFFD84A
            context.fill(Path(CGRect(
                x: snap(layout.foot.x + cos(angle) * reach, s),
                y: snap(layout.foot.y - layout.workerPixel * 9 - abs(sin(angle)) * reach * 0.9, s), width: s, height: s)), with: .color(Color(hex: color)))
        }
        for line in 0..<3 { // 뛰는 줄
            let length = layout.workerPixel * CGFloat(8 - line)
            let gap = layout.workerPixel * 10
            let x = scene.trip.headsWest ? layout.foot.x + gap : layout.foot.x - gap - length
            context.fill(Path(CGRect(x: x, y: layout.foot.y - layout.workerPixel * CGFloat(5 + line * 4), width: length, height: s * 0.8)), with: .color(.white))
        }
    }

    private static func snap(_ value: CGFloat, _ s: CGFloat) -> CGFloat { (value / s).rounded() * s }
}

// MARK: - 지구 위의 길

struct Vector3 {
    var x, y, z: Double

    static func + (a: Vector3, b: Vector3) -> Vector3 { Vector3(x: a.x + b.x, y: a.y + b.y, z: a.z + b.z) }
    static func * (a: Vector3, k: Double) -> Vector3 { Vector3(x: a.x * k, y: a.y * k, z: a.z * k) }
    func dot(_ b: Vector3) -> Double { x * b.x + y * b.y + z * b.z }
    func cross(_ b: Vector3) -> Vector3 { Vector3(x: y * b.z - z * b.y, y: z * b.x - x * b.z, z: x * b.y - y * b.x) }
    var unit: Vector3 { self * (1 / max(dot(self).squareRoot(), 1e-9)) }
}

/// 두 도시를 잇는 가장 짧은 길
struct Route {
    let start: Vector3
    let end: Vector3
    let angle: Double

    init(from: (latitude: Double, longitude: Double), to: (latitude: Double, longitude: Double)) {
        func point(_ place: (latitude: Double, longitude: Double)) -> Vector3 {
            let (a, o) = (place.latitude * .pi / 180, place.longitude * .pi / 180)
            return Vector3(x: cos(a) * cos(o), y: cos(a) * sin(o), z: sin(a))
        }
        start = point(from)
        end = point(to)
        angle = acos(min(1, max(-1, start.dot(end))))
    }

    func point(at t: Double) -> Vector3 {
        start * (sin((1 - t) * angle) / sin(angle)) + end * (sin(t * angle) / sin(angle))
    }

    /// 화면의 오른쪽·위·앞이 지구의 어느 쪽인지. 걷는 쪽이 늘 좌우가 되게 돌린다
    func axes(at t: Double, headsWest: Bool, tilt: Double) -> (right: Vector3, up: Vector3, toward: Vector3) {
        let here = point(at: t).unit
        let ahead = point(at: min(1, t + 0.02))
        let heading = ahead + point(at: min(1, t + 0.02) - 0.04) * -1
        let right = (heading + here * -heading.dot(here)).unit * (headsWest ? -1 : 1)
        let side = right.cross(here)
        return (right, here * cos(tilt) + side * -sin(tilt), here * sin(tilt) + side * cos(tilt))
    }
}

/// 늘 같은 차례로 나오는 난수. 별과 반짝이 자리가 그릴 때마다 튀지 않게
struct PixelRandom {
    private var state: UInt64
    init(seed: UInt64) { state = seed &* 0x9E37_79B9_7F4A_7C15 | 1 }

    mutating func next() -> Double {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return Double(state >> 11) / Double(1 << 53)
    }
}

extension Color {
    init(hex: UInt32) {
        self.init(.sRGB, red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}
