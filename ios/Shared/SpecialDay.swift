// 기념일과 그날의 멘트. 쉬는 날은 2027년 월력요항(우주항공청) 기준.
// 열쇠가 "월-일"이면 해마다, "연-월-일"이면 그 해에만. 설날·추석·대체공휴일은 해마다 더해야 한다.

struct SpecialDay: Equatable {
    let name: String
    let off: Bool
    let hat: Hat?
    let caption: String?
    let lines: [String]
    let endLines: [String]
}

enum Hat: String { case party, gat, santa }

extension SpecialDay {
    static let newYear = SpecialDay(
        name: "새해 첫날", off: true, hat: .party, caption: nil,
        lines: [
            "새해 복 많이 받고\n칼퇴 많이 하세요",
            "작심삼일 1일차",
            "올해 목표: 건강, 칼퇴,\n그리고 칼퇴",
            "떡국 먹고\n나이도 먹었다",
            "새해 첫날부터\n걷는 사람 나야 나",
        ],
        endLines: [
            "새해 첫 퇴근!",
            "올해도 칼퇴 가보자고",
        ]
    )

    static let firstWorkday = SpecialDay(
        name: "새해 첫 출근", off: false, hat: .party, caption: "새해 첫 퇴근까지",
        lines: [
            "새해 첫 출근!\n벌써 집에 가고 싶다",
            "새해 복 많이 받으세요\n(오늘만 서른 번째)",
            "올해도 잘 부탁드립니다\n(제발요)",
            "작년에 미룬 일이\n나를 기다리고 있었다",
            "비밀번호가\n기억 안 난다",
            "{lastYear}년이라고 쓰고\n지우는 중",
            "새해 목표: 칼퇴\n오늘부터 1일",
            "작심삼일도\n오늘 끝났다",
            "올해 연차 충전 완료!\n언제 쓰지",
            "시무식 말고\n종무식 주세요",
        ],
        endLines: [
            "새해 첫 퇴근!!",
            "올해 첫 칼퇴 성공",
            "이제 이걸 1년 더...",
        ]
    )

    private static let seollal = SpecialDay(
        name: "설 연휴", off: true, hat: .gat, caption: nil,
        lines: [
            "세뱃돈 받던 시절이\n그립다",
            "전 부치다 도망쳤다",
            "결혼은 언제 하니 피해서\n걷는 중",
            "새해 복 두 번 받기",
        ],
        endLines: [
            "연휴 만세",
        ]
    )

    private static let chuseok = SpecialDay(
        name: "추석 연휴", off: true, hat: .gat, caption: nil,
        lines: [
            "더도 말고 덜도 말고\n오늘만 같아라",
            "송편 먹고 걷는 중\n(칼로리 소모)",
            "달이 월급처럼\n꽉 찼다",
            "보름달아 칼퇴하게 해줘",
        ],
        endLines: [
            "연휴 만세",
        ]
    )

    static let table: [String: SpecialDay] = [
        "12-31": SpecialDay(
            name: "올해 마지막 날", off: false, hat: .party, caption: "올해 마지막 퇴근까지",
            lines: [
                "{year}년의\n마지막 퇴근길",
                "내년에 봬요\n(진짜 내년임)",
                "이 일은 내년의 나에게\n맡기겠습니다",
                "일 년 동안\n고생했다 나 자신",
                "제야의 종보다\n퇴근 종이 먼저다",
                "올해 안에 드린다고 했죠\n아직 올해입니다",
                "새해 목표: 칼퇴",
                "남은 연차가\n나를 보고 운다",
            ],
            endLines: [
                "{year}년 퇴근!!",
                "올해도 무사히 퇴근",
                "내년에 만나요~",
            ]
        ),
        "1-1": .newYear,
        "2027-2-6": .seollal,
        "2027-2-7": .seollal,
        "2027-2-8": .seollal,
        "2027-2-9": SpecialDay(
            name: "설 대체공휴일", off: true, hat: .gat, caption: nil,
            lines: [
                "세뱃돈 받던 시절이\n그립다",
                "전 부치다 도망쳤다",
                "결혼은 언제 하니 피해서\n걷는 중",
                "새해 복 두 번 받기",
            ],
            endLines: [
                "연휴 만세",
            ]
        ),
        "2-14": SpecialDay(
            name: "밸런타인데이", off: false, hat: nil, caption: nil,
            lines: [
                "초콜릿은 내가 나한테\n주는 거지",
                "사랑보다 퇴근",
            ],
            endLines: []
        ),
        "3-1": SpecialDay(
            name: "삼일절", off: true, hat: nil, caption: nil,
            lines: [
                "대한독립 만세!",
                "태극기 달고 나왔다",
            ],
            endLines: [
                "만세!",
            ]
        ),
        "3-14": SpecialDay(
            name: "화이트데이", off: false, hat: nil, caption: nil,
            lines: [
                "사탕 말고 연차 주세요",
            ],
            endLines: []
        ),
        "4-1": SpecialDay(
            name: "만우절", off: false, hat: nil, caption: nil,
            lines: [
                "저 오늘 야근하고 싶어요\n(만우절)",
                "퇴사합니다!\n...만우절이에요",
                "회의 취소됐대요\n(만우절)",
                "월급 두 배래\n(만우절)",
            ],
            endLines: []
        ),
        "5-1": SpecialDay(
            name: "노동절", off: true, hat: nil, caption: nil,
            lines: [
                "오늘은 노동자의 날\n그래서 논다",
                "일 안 하는 게\n오늘의 일",
            ],
            endLines: [
                "잘 쉬었다!",
            ]
        ),
        "2027-5-3": SpecialDay(
            name: "노동절 대체공휴일", off: true, hat: nil, caption: nil,
            lines: [
                "대체공휴일 만든 분\n복 받으세요",
                "월요일인데 안 바쁘다\n이게 행복이지",
                "일요일이 두 번 온 기분",
            ],
            endLines: [
                "내일은 진짜 출근...",
            ]
        ),
        "5-5": SpecialDay(
            name: "어린이날", off: true, hat: nil, caption: nil,
            lines: [
                "마음만은 어린이입니다",
                "어른이도 선물 주세요",
            ],
            endLines: [
                "내일의 어른 화이팅",
            ]
        ),
        "5-8": SpecialDay(
            name: "어버이날", off: false, hat: nil, caption: nil,
            lines: [
                "엄마 아빠한테\n전화했어?",
                "효도는 카네이션보다 전화",
            ],
            endLines: []
        ),
        "2027-5-13": SpecialDay(
            name: "부처님오신날", off: true, hat: nil, caption: nil,
            lines: [
                "번뇌를 내려놓고 걷는 중",
                "출근도 퇴근도\n다 마음에 달렸다",
            ],
            endLines: [
                "성불 직전",
            ]
        ),
        "6-6": SpecialDay(
            name: "현충일", off: true, hat: nil, caption: nil,
            lines: [
                "오늘은 조용히 걷기",
                "감사한 마음으로 한 걸음",
            ],
            endLines: [
                "오늘도 고맙습니다",
            ]
        ),
        "7-17": SpecialDay(
            name: "제헌절", off: true, hat: nil, caption: nil,
            lines: [
                "칼퇴를 헌법에 넣어주세요",
                "제헌절이 다시 쉰다\n만세",
            ],
            endLines: [
                "잘 쉬었다!",
            ]
        ),
        "2027-7-19": SpecialDay(
            name: "제헌절 대체공휴일", off: true, hat: nil, caption: nil,
            lines: [
                "대체공휴일 만든 분\n복 받으세요",
                "월요일인데 안 바쁘다\n이게 행복이지",
                "일요일이 두 번 온 기분",
            ],
            endLines: [
                "내일은 진짜 출근...",
            ]
        ),
        "8-15": SpecialDay(
            name: "광복절", off: true, hat: nil, caption: nil,
            lines: [
                "대한독립 만세!",
                "빛을 되찾은 날\n햇빛도 뜨겁다",
            ],
            endLines: [
                "만세!",
            ]
        ),
        "2027-8-16": SpecialDay(
            name: "광복절 대체공휴일", off: true, hat: nil, caption: nil,
            lines: [
                "대체공휴일 만든 분\n복 받으세요",
                "월요일인데 안 바쁘다\n이게 행복이지",
                "일요일이 두 번 온 기분",
            ],
            endLines: [
                "내일은 진짜 출근...",
            ]
        ),
        "2027-9-14": .chuseok,
        "2027-9-15": .chuseok,
        "2027-9-16": .chuseok,
        "10-3": SpecialDay(
            name: "개천절", off: true, hat: nil, caption: nil,
            lines: [
                "하늘이 열린 날\n퇴근길도 열렸다",
            ],
            endLines: [
                "잘 쉬었다!",
            ]
        ),
        "2027-10-4": SpecialDay(
            name: "개천절 대체공휴일", off: true, hat: nil, caption: nil,
            lines: [
                "대체공휴일 만든 분\n복 받으세요",
                "월요일인데 안 바쁘다\n이게 행복이지",
                "일요일이 두 번 온 기분",
            ],
            endLines: [
                "내일은 진짜 출근...",
            ]
        ),
        "10-9": SpecialDay(
            name: "한글날", off: true, hat: nil, caption: nil,
            lines: [
                "회의 말고 모임\n리마인드 말고 귀띔",
                "세종대왕님 감사합니다\nASAP는 좀 그래요",
            ],
            endLines: [
                "잘 쉬었다!",
            ]
        ),
        "2027-10-11": SpecialDay(
            name: "한글날 대체공휴일", off: true, hat: nil, caption: nil,
            lines: [
                "대체공휴일 만든 분\n복 받으세요",
                "월요일인데 안 바쁘다\n이게 행복이지",
                "일요일이 두 번 온 기분",
            ],
            endLines: [
                "내일은 진짜 출근...",
            ]
        ),
        "10-31": SpecialDay(
            name: "핼러윈", off: false, hat: nil, caption: nil,
            lines: [
                "무서운 얘기 해줄까?\n내일 월요일",
                "퇴근 안 시켜주면\n장난칠 거예요",
            ],
            endLines: []
        ),
        "11-11": SpecialDay(
            name: "빼빼로데이", off: false, hat: nil, caption: nil,
            lines: [
                "빼빼로는\n월급처럼 얇다",
                "하나만 주세요 진짜 하나만",
            ],
            endLines: []
        ),
        "12-24": SpecialDay(
            name: "크리스마스이브", off: false, hat: .santa, caption: nil,
            lines: [
                "산타도 오늘은 야근이래",
                "선물은 칼퇴로 받을게요",
                "루돌프야 나도 태워줘",
            ],
            endLines: [
                "메리 퇴근마스!",
            ]
        ),
        "12-25": SpecialDay(
            name: "크리스마스", off: true, hat: .santa, caption: nil,
            lines: [
                "메리 크리스마스!",
                "산타 할아버지\n연차 하나만 주세요",
            ],
            endLines: [
                "메리 크리스마스!",
            ]
        ),
        "2027-12-27": SpecialDay(
            name: "크리스마스 대체공휴일", off: true, hat: nil, caption: nil,
            lines: [
                "대체공휴일 만든 분\n복 받으세요",
                "월요일인데 안 바쁘다\n이게 행복이지",
                "일요일이 두 번 온 기분",
            ],
            endLines: [
                "내일은 진짜 출근...",
            ]
        ),
    ]
}
