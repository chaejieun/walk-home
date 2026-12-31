import SwiftUI

struct ClosetView: View {
    @Environment(SettingsStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), spacing: 12)], spacing: 12) {
                    ForEach(Outfit.all.indices, id: \.self) { index in
                        OutfitCard(index: index, isOn: store.settings.outfit == index) { store.settings.outfit = index }
                    }
                }
                .padding(16)
            }
            .navigationTitle("옷장")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("완료") { dismiss() } }
            }
        }
    }
}

private struct OutfitCard: View {
    let index: Int
    let isOn: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                OutfitView(outfit: index).frame(height: 92)
                Text(Outfit.all[index].name)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(10)
            .frame(maxWidth: .infinity)
            .background(PixelBox(step: 4).fill(isOn ? Color.sun : Color(hex: 0xBFE3F5)))
            .overlay(alignment: .topTrailing) {
                if isOn { Image(systemName: "checkmark").font(.system(size: 14, weight: .black)).foregroundStyle(Color.ink).padding(9) }
            }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}
