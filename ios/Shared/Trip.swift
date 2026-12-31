import Foundation

/// 서울에서 걸어가는 하루 여행. countries는 가는 길을 20칸으로 나눠 미리 구해 둔 나라 이름 (빈 이름은 바다)
struct Trip: Equatable, Identifiable {
    let city: String
    let latitude: Double
    let longitude: Double
    let kilometers: Int
    let countries: [String]
    var id: String { city }

    /// 서쪽으로 걸으면 왼쪽을 본다
    var headsWest: Bool {
        (longitude - Trip.seoul.longitude + 540).truncatingRemainder(dividingBy: 360) - 180 < 0
    }

    func country(at progress: Double) -> String? {
        let index = min(max(Int(progress * 20), 0), countries.count - 1)
        return countries[index].isEmpty ? nil : countries[index]
    }

    static let seoul = (latitude: 37.57, longitude: 127.0)

    static func named(_ city: String) -> Trip? { all.first { $0.city == city } }

    static let all: [Trip] = [
        Trip(city: "파리", latitude: 48.86, longitude: 2.35, kilometers: 8966, countries: route("대한민국*1,중국*2,몽골*1,러시아*12,바다*3,독일*1,프랑스*1")),
        Trip(city: "런던", latitude: 51.5, longitude: -0.12, kilometers: 8858, countries: route("대한민국*1,중국*2,몽골*1,러시아*7,바다*3,러시아*1,핀란드*2,스웨덴*1,바다*2,영국*1")),
        Trip(city: "로마", latitude: 41.9, longitude: 12.5, kilometers: 8967, countries: route("대한민국*1,중국*2,몽골*2,러시아*11,우크라이나*2,헝가리*1,보스니아 헤르체고비나*1,이탈리아*1")),
        Trip(city: "하노이", latitude: 21.03, longitude: 105.85, kilometers: 2742, countries: route("대한민국*1,바다*5,중국*13,베트남*2")),
        Trip(city: "방콕", latitude: 13.75, longitude: 100.5, kilometers: 3725, countries: route("대한민국*1,바다*3,중국*10,베트남*3,태국*4")),
        Trip(city: "시드니", latitude: -33.87, longitude: 151.2, kilometers: 8329, countries: route("대한민국*1,바다*11,파푸아뉴기니*2,바다*1,호주*6")),
        Trip(city: "발리", latitude: -8.41, longitude: 115.19, kilometers: 5258, countries: route("대한민국*1,바다*8,필리핀*2,바다*3,말레이시아*1,바다*1,인도네시아*1,바다*1,인도네시아*1,바다*1,인도네시아*1")),
        Trip(city: "도쿄", latitude: 35.68, longitude: 139.69, kilometers: 1151, countries: route("대한민국*4,바다*11,일본*6")),
        Trip(city: "뉴욕", latitude: 40.71, longitude: -74, kilometers: 11052, countries: route("대한민국*1,중국*2,러시아*3,바다*1,러시아*1,바다*5,캐나다*1,러시아*1,바다*3,캐나다*2,바다*1")),
        Trip(city: "하와이", latitude: 21.31, longitude: -157.86, kilometers: 7309, countries: route("대한민국*1,바다*19,미국*1")),
        Trip(city: "밴쿠버", latitude: 49.28, longitude: -123.12, kilometers: 8158, countries: route("대한민국*1,바다*1,러시아*2,바다*4,러시아*1,바다*5,미국*1,바다*3,캐나다*3")),
        Trip(city: "이스탄불", latitude: 41.01, longitude: 28.98, kilometers: 7955, countries: route("대한민국*1,바다*1,중국*2,몽골*5,러시아*1,카자흐스탄*6,러시아*2,바다*3")),
        Trip(city: "카이로", latitude: 30.04, longitude: 31.24, kilometers: 8487, countries: route("대한민국*1,바다*1,중국*2,몽골*4,중국*2,카자흐스탄*3,우즈베키스탄*1,투르크메니스탄*1,바다*1,이란*1,이라크*1,시리아*1,이스라엘*1,이집트*1")),
        Trip(city: "두바이", latitude: 25.2, longitude: 55.27, kilometers: 6786, countries: route("대한민국*1,바다*2,중국*10,인도*2,파키스탄*2,아프가니스탄*1,이란*2,아랍에미리트*1")),
        Trip(city: "헬싱키", latitude: 60.17, longitude: 24.94, kilometers: 7058, countries: route("대한민국*1,북한*1,중국*2,몽골*1,러시아*15,핀란드*1")),
        Trip(city: "바르셀로나", latitude: 41.39, longitude: 2.17, kilometers: 9603, countries: route("대한민국*1,중국*2,몽골*1,러시아*11,벨라루스*1,폴란드*1,체코*1,독일*1,프랑스*1,스페인*1")),
        Trip(city: "타이베이", latitude: 25.03, longitude: 121.56, kilometers: 1486, countries: route("대한민국*2,바다*18,대만*1")),
        Trip(city: "싱가포르", latitude: 1.35, longitude: 103.82, kilometers: 4674, countries: route("대한민국*1,바다*4,중국*4,바다*11,싱가포르*1")),
        Trip(city: "뭄바이", latitude: 19.08, longitude: 72.88, kilometers: 5597, countries: route("대한민국*1,바다*1,중국*11,부탄*1,네팔*1,인도*6")),
        Trip(city: "프라하", latitude: 50.08, longitude: 14.44, kilometers: 8249, countries: route("대한민국*1,중국*3,몽골*1,러시아*13,리투아니아*1,폴란드*1,체코*1")),
        Trip(city: "레이캬비크", latitude: 64.15, longitude: -21.94, kilometers: 8380, countries: route("대한민국*1,중국*4,러시아*3,바다*1,러시아*3,바다*7,러시아*1,아이슬란드*1")),
        Trip(city: "울란바토르", latitude: 47.92, longitude: 106.9, kilometers: 1995, countries: route("대한민국*1,북한*2,바다*1,중국*10,몽골*7")),
    ]

    /// "중국*3,바다*2" → 나라 이름을 칸 수만큼 늘어놓는다
    private static func route(_ text: String) -> [String] {
        text.split(separator: ",").flatMap { part -> [String] in
            let pieces = part.split(separator: "*")
            let name = pieces[0] == "바다" ? "" : String(pieces[0])
            return Array(repeating: name, count: Int(pieces[1]) ?? 1)
        }
    }
}
