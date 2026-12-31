# 걸어서 퇴근 (아이폰 앱)

SwiftUI + WidgetKit, iOS 17 이상. 외부 라이브러리와 서버가 없고, 설정은 기기에만 저장합니다.

## 처음 열기

1. `WalkHome.xcodeproj`를 Xcode로 엽니다.
2. **WalkHome**과 **WalkHomeWidget** 타겟의 Signing & Capabilities에서 Team을 고릅니다.
3. App Groups에 `group.com.chae.WalkHome`이 켜져 있는지 봅니다. 빨간 글씨면 새로고침을 누릅니다.
4. 아이폰을 연결하고 실행합니다. 앱을 한 번 연 뒤 위젯을 추가합니다.

## 폴더

- `Shared/` 앱과 위젯이 함께 쓰는 코드
  - `WorkCalendar` 쉬는 날과 근무 시간 계산, `WalkScene` 한순간에 보이는 모든 것
  - `SpecialDay` 기념일과 멘트, `Lines` 평소 멘트, `Trip` 도시와 지나는 나라
  - `Worker` 옷 입은 픽셀 직장인, `ScenePainter` 하늘·지구·반짝이 그리기
- `WalkHome/` 첫 화면, 옷장, 설정
- `WalkHomeWidget/` 홈 화면과 잠금 화면 위젯
- `WalkHomeTests/` 날짜 계산 테스트와 화면 그림 뽑기

## 해마다 할 일

설날, 추석, 대체공휴일은 2027년까지만 있습니다. 다음 해 월력요항이 나오면 `Shared/SpecialDay.swift`에 `"연-월-일"` 열쇠로 더합니다.

## 테스트

```bash
xcodebuild test -project WalkHome.xcodeproj -scheme WalkHome -destination 'platform=iOS Simulator,name=iPhone 17'
```

PR을 올리면 GitHub Actions가 같은 테스트를 돌리고, 화면 그림을 `ios-snapshots`에 남깁니다.
