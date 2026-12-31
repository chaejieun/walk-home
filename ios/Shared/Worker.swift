import Foundation

struct Outfit: Equatable {
    enum Fit { case plain, stripe, check, padding, overalls, hanbok, pajamas, hoodie, suit }

    let name: String
    let isWoman: Bool
    let fit: Fit
    let top: UInt32
    let bottom: UInt32
    let hair: UInt32

    static let all: [Outfit] = [
        Outfit(name: "핑크 블라우스", isWoman: true, fit: .plain, top: 0xF07FA8, bottom: 0x5B3F8C, hair: 0x6B3A1F),
        Outfit(name: "하늘 줄무늬", isWoman: true, fit: .stripe, top: 0x8CC4F2, bottom: 0x33457F, hair: 0x6B3A1F),
        Outfit(name: "노랑 멜빵바지", isWoman: true, fit: .overalls, top: 0xF6C945, bottom: 0x5B8FD0, hair: 0xE2B34C),
        Outfit(name: "빨강 패딩", isWoman: true, fit: .padding, top: 0xDD4A3F, bottom: 0x2F2F3A, hair: 0x2B2632),
        Outfit(name: "민트 후드티", isWoman: true, fit: .hoodie, top: 0x6FCFB0, bottom: 0x7D8494, hair: 0xF39ABC),
        Outfit(name: "핑크 한복", isWoman: true, fit: .hanbok, top: 0xF39ABC, bottom: 0xC93B45, hair: 0x2B2632),
        Outfit(name: "보라 잠옷", isWoman: true, fit: .pajamas, top: 0x9A74D6, bottom: 0x9A74D6, hair: 0x6B3A1F),
        Outfit(name: "주황 체크", isWoman: true, fit: .check, top: 0xF28A3A, bottom: 0x7A4F2E, hair: 0xC2452F),
        Outfit(name: "흰 셔츠", isWoman: false, fit: .plain, top: 0xFFFFFF, bottom: 0x33457F, hair: 0x3A2418),
        Outfit(name: "회색 정장", isWoman: false, fit: .suit, top: 0x5A6379, bottom: 0x5A6379, hair: 0x2B2632),
        Outfit(name: "초록 줄무늬", isWoman: false, fit: .stripe, top: 0x3F9A5B, bottom: 0xC9AB7C, hair: 0x3A2418),
        Outfit(name: "청 멜빵바지", isWoman: false, fit: .overalls, top: 0xFFFFFF, bottom: 0x5B8FD0, hair: 0x6B3A1F),
        Outfit(name: "노랑 패딩", isWoman: false, fit: .padding, top: 0xF6C945, bottom: 0x2F2F3A, hair: 0x2B2632),
        Outfit(name: "하늘 한복", isWoman: false, fit: .hanbok, top: 0x8CC4F2, bottom: 0xE9EBF2, hair: 0x2B2632),
        Outfit(name: "회색 후드티", isWoman: false, fit: .hoodie, top: 0x9AA1B0, bottom: 0x2F2F3A, hair: 0x4D74DD),
        Outfit(name: "빨강 체크", isWoman: false, fit: .check, top: 0xDD4A3F, bottom: 0x5B8FD0, hair: 0x3A2418),
    ]
}

/// 옷을 입힌 픽셀 직장인. 색은 0xRRGGBB, 빈 칸은 nil
struct Worker {
    enum Pose { case step, stand, swim, sit, done }

    static let columns = 14
    static let ink: UInt32 = 0x141A33
    static let skin: UInt32 = 0xFFCF9F

    static let ring: UInt32 = 0xFF7A2F

    let rows: [[UInt32?]]
    let isSwimming: Bool
    let hair: UInt32

    init(pose: Pose, outfit index: Int, hat: Hat?) {
        let outfit = Outfit.all.indices.contains(index) ? Outfit.all[index] : Outfit.all[0]
        let pixels = (outfit.isWoman ? WorkerPixels.woman : WorkerPixels.man)[pose] ?? []
        let neck = pose == .done ? 7 : 6
        let body = pixels.enumerated().map { y, line -> [UInt32?] in
            let row = Array(line)
            return row.indices.map { Self.color(row: row, x: $0, y: y, neck: neck, pose: pose, outfit: outfit) }
        }
        let top = (hat.flatMap { WorkerPixels.hats[$0] } ?? []).map { $0.map { Self.hatColors[$0] } }
        rows = top + body
        hair = outfit.hair
        isSwimming = pose == .swim
    }

    private static func color(row: [Character], x: Int, y: Int, neck: Int, pose: Pose, outfit: Outfit) -> UInt32? {
        let mark = row[x]
        let (top, bottom, white) = (outfit.top, outfit.bottom, UInt32(0xFFFFFF))
        if mark == "." { return nil }
        if mark == "h" || mark == "v" { return outfit.hair }
        if row.contains("o") { return palette[mark] } // 튜브가 있는 줄은 그대로

        let isTie = mark == "t" || (outfit.isWoman && mark == "w")
        let dotted = (x + y * 2) % 5 == 0 ? white : top
        switch mark {
        case "w", "g", "t":
            switch outfit.fit {
            case .stripe: return (y - neck) % 2 != 0 ? top : white
            case .check: return x % 3 == 0 || (y - neck) % 3 == 1 ? top.darker : top
            case .padding: return mark == "t" || (y - neck) % 2 == 0 ? top.darker : top
            case .overalls: return (y >= neck + 2 && (5...8).contains(x)) || x == 5 || x == 8 ? bottom : top
            case .hanbok: return isTie ? (y - neck < 2 ? white : 0xD8344A) : top
            case .pajamas: return dotted
            case .hoodie: return isTie ? top.darker : top
            case .plain, .suit:
                if outfit.isWoman { return mark == "g" ? top : white }
                if mark == "t" { return palette["t"] }
                let besideTie = (x > 0 && row[x - 1] == "t") || (x + 1 < row.count && row[x + 1] == "t")
                return outfit.fit == .suit && besideTie ? white : top
            }
        case "p", "q":
            return outfit.fit == .pajamas ? dotted : bottom
        case "s" where outfit.fit == .hanbok && outfit.isWoman && y > neck + 5 && pose != .sit:
            return bottom // 긴 한복 치마
        default:
            return palette[mark]
        }
    }

    private static let palette: [Character: UInt32] = [
        "h": 0x3A2418,
        "s": 0xFFCF9F,
        "e": 0x141A33,
        "r": 0xE0644F,
        "w": 0xFFFFFF,
        "t": 0xE23B3B,
        "p": 0x33457F,
        "b": 0x9A5A2C,
        "k": 0x1B1B22,
        "o": 0xFF7A2F,
        "y": 0xFFD84A,
        "g": 0xF07FA8,
        "q": 0x5B3F8C,
        "c": 0xF59A8B,
        "v": 0x6B3A1F,
    ]

    private static let hatColors: [Character: UInt32] = [
        "y": 0xFFD84A, "r": 0xF2568A, "k": 0x23232B, "x": 0xD8323C, "w": 0xFFFFFF,
    ]
}

extension UInt32 {
    var darker: UInt32 { scaled(0.78) }

    func scaled(_ amount: Double) -> UInt32 {
        func part(_ shift: UInt32) -> UInt32 { UInt32((Double((self >> shift) & 0xFF) * amount).rounded()) << shift }
        return part(16) | part(8) | part(0)
    }

    /// 0 어두움 ~ 1 밝음
    var luminance: Double {
        (Double((self >> 16) & 0xFF) * 0.3 + Double((self >> 8) & 0xFF) * 0.59 + Double(self & 0xFF) * 0.11) / 255
    }
}
