import SwiftUI

struct FlashcardDetailView: View {
    @EnvironmentObject var vm: FlashcardsViewModel
    let card: Flashcard
    @State private var flipped = false
    @State private var showEdit = false

    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            ZStack {
                // Front
                CardFace(text: card.term, subtitle: "Term", color: .indigo)
                    .opacity(flipped ? 0 : 1)
                    .rotation3DEffect(.degrees(flipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))

                // Back
                CardFace(text: card.definition, subtitle: "Definition", color: .teal)
                    .opacity(flipped ? 1 : 0)
                    .rotation3DEffect(.degrees(flipped ? 0 : -180), axis: (x: 0, y: 1, z: 0))
            }
            .frame(maxWidth: .infinity, maxHeight: 320)
            .animation(.spring(response: 0.5, dampingFraction: 0.8), value: flipped)
            .onTapGesture {
                flipped.toggle()
            }
            .padding()

            HStack(spacing: 12) {
                Button {
                    vm.toggleFavorite(card)
                } label: {
                    Label(card.isFavorite ? "Unfavorite" : "Favorite", systemImage: card.isFavorite ? "star.slash.fill" : "star.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                Button {
                    showEdit = true
                } label: {
                    Label("Edit", systemImage: "pencil")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }

            Spacer()
        }
        .padding()
        .navigationTitle(card.term)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(role: .destructive) {
                    vm.delete(card)
                } label: {
                    Image(systemName: "trash")
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            FlashcardFormView(mode: .edit, card: card)
        }
    }
}
