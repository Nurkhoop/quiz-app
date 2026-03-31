import SwiftUI

struct CardFace: View {
    let text: String
    let subtitle: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Text(subtitle.uppercased())
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(text)
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(color.opacity(0.12), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(color.opacity(0.25))
        }
        .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
