import SwiftUI

struct SettingsView: View {
    @Environment(SettingsStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        @Bindable var store = store
        NavigationStack {
            Form {
                Section("근무 시간") {
                    DatePicker("출근", selection: time($store.settings.startMinutes), displayedComponents: .hourAndMinute)
                    DatePicker("퇴근", selection: time($store.settings.endMinutes), displayedComponents: .hourAndMinute)
                    if store.settings.endMinutes <= store.settings.startMinutes {
                        Text("퇴근이 출근보다 빨라서 다음 날 퇴근으로 셀게요.").font(.footnote).foregroundStyle(.secondary)
                    }
                }
                Section("일하는 요일") {
                    HStack(spacing: 6) {
                        ForEach([2, 3, 4, 5, 6, 7, 1], id: \.self) { weekday in dayButton(weekday) }
                    }
                    Toggle("공휴일엔 쉬기", isOn: $store.settings.restsOnHolidays)
                }
                Section("여행") {
                    Picker("도시", selection: $store.settings.city) {
                        Text("매일 다른 도시").tag(String?.none)
                        ForEach(Trip.all) { Text($0.city).tag(String?.some($0.city)) }
                    }
                }
                Section("위젯 넣기") {
                    Text("홈 화면: 빈 곳을 길게 누르고 편집 › 위젯 추가 › 걸어서 퇴근")
                    Text("잠금 화면: 길게 누르고 사용자화 › 잠금 화면 › 위젯 추가")
                    Text("홈 화면 위젯의 직장인을 누르면 옷을 갈아입어요.")
                }
                .font(.subheadline)
                Section {
                    Link("웹에서 걷기", destination: URL(string: "https://chaejieun.github.io/walk-home/")!)
                    Link("개인정보처리방침", destination: URL(string: "https://chaejieun.github.io/walk-home/privacy.html")!)
                    LabeledContent("버전", value: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "")
                } header: {
                    Text("정보")
                } footer: {
                    Text("근무 시간과 옷은 이 기기에만 저장돼요.\n지구: NASA Blue Marble · 나라 경계: Natural Earth\n공휴일: 우주항공청 2027년 월력요항")
                }
            }
            .navigationTitle("설정")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("완료") { dismiss() } }
            }
        }
    }

    private func dayButton(_ weekday: Int) -> some View {
        let isOn = store.settings.workdays.contains(weekday)
        let name = ["일", "월", "화", "수", "목", "금", "토"][weekday - 1]
        return Button {
            if isOn { store.settings.workdays.remove(weekday) } else { store.settings.workdays.insert(weekday) }
        } label: {
            Text(name)
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundStyle(isOn ? Color.ink : .secondary)
                .frame(maxWidth: .infinity, minHeight: 44)
                .background(PixelBox().fill(isOn ? Color.sun : Color.secondary.opacity(0.15)))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(name)요일")
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }

    /// 자정부터 센 분 ↔ 시각 고르는 칸
    private func time(_ minutes: Binding<Int>) -> Binding<Date> {
        Binding {
            Calendar.current.date(bySettingHour: minutes.wrappedValue / 60, minute: minutes.wrappedValue % 60, second: 0, of: .now) ?? .now
        } set: { date in
            let parts = Calendar.current.dateComponents([.hour, .minute], from: date)
            minutes.wrappedValue = (parts.hour ?? 0) * 60 + (parts.minute ?? 0)
        }
    }
}
