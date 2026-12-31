# 걸어서 퇴근

> 고진감래: 고용해주셔서 진짜 감사하지만 집에 갈래

![걸어서 퇴근](og.png)

출근하면 서울에서 출발해 퇴근할 때까지 지구를 걷는 위젯입니다. 가고 싶은 도시를 고르면 퇴근 시간에 도착하고, 가는 길에 지나는 나라의 음식을 먹습니다.

**바로 해보기:** https://chaejieun.github.io/walk-home/

- **기념일 멘트:** 공휴일, 연말, 새해 첫 출근 등 특별한 날에는 다른 말을 합니다. 해마다 바뀌는 날짜(설날, 추석, 대체공휴일 등)는 2027년까지 들어 있습니다.
- **퇴근 1시간 전:** 남은 시간이 `-43분`처럼 바뀌고, 10분 전부터 뛰고, 퇴근하면 폭죽이 터집니다.
- **꾸미기:** 머리, 옷, 바지·치마, 소품을 고를 수 있습니다.

## 위젯으로 쓰기

- **브라우저:** 크롬이나 엣지로 위 주소를 열고 `위젯으로 띄우기`를 누릅니다.
- **윈도우 앱:** [Releases](https://github.com/chaejieun/walk-home/releases)에서 exe를 받습니다. 서명이 없어서 처음 실행할 때 윈도우 경고가 뜰 수 있습니다.
- **아이폰:** `iphone-widget`은 Claude 앱의 위젯 코드입니다. 홈 화면과 잠금 화면에서 쓸 수 있고 iOS 26.4 이상이 필요합니다. 이 폴더만으로 따로 설치할 수는 없습니다.

## 개인정보

회사 위치, 근무 시간, 멘트와 기록은 사용하는 기기에만 저장되고 서버로 보내지 않습니다. 웹 버전은 글꼴과 3D 라이브러리를 jsDelivr에서 받습니다.

## 개발

웹은 `index.html`을 정적 서버로 열면 됩니다. 윈도우 앱은 `widget` 폴더에서 `npm install` 후 `npm start`로 실행합니다. 새 exe를 공개하려면 `widget/package.json`의 version을 올리고 Actions의 `윈도우 위젯 만들기`에서 Run workflow를 누릅니다.

아이폰 앱은 `ios` 폴더에 있습니다. 여는 법은 [ios/README.md](ios/README.md)를 보세요.

## 사용한 자료

- 지구 사진: NASA Blue Marble
- 나라 경계: Natural Earth ([world-atlas](https://github.com/topojson/world-atlas))
- 3D: [three.js](https://threejs.org) (MIT)
- 글꼴: [Galmuri](https://galmuri.quiple.dev) (OFL)
