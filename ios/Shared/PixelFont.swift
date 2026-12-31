import SwiftUI

extension Font {
    /// 웹 버전과 같은 도트 글꼴 (갈무리11, OFL). 한 칸이 화면 점에 맞게 4pt 단위로 맞춘다
    static func pixel(_ size: CGFloat) -> Font {
        .custom("Galmuri11", fixedSize: max(12, (size / 4).rounded() * 4))
    }
}
