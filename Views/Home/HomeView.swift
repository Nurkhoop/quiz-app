import SwiftUI

struct HomeView: View {
    @EnvironmentObject var vm: FlashcardsViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("Flashcards")
                    .font(.largeTitle).bold()
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 12) {
                    SummaryCard(title: "Total", value: "\(vm.flashcards.count)", color: .indigo)
                    SummaryCard(title: "Favorites", value: "\(vm.flashcards.filter { $0.isFavorite }.count)", color: .pink)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Recently Added")
                        .font(.title3).bold()
                    ForEach(vm.flashcards.sorted(by: { $0.createdAt > $1.createdAt }).prefix(3)) { card in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(card.term).font(.headline)
                                Text(card.category.displayName)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Image(systemName: card.isFavorite ? "star.fill" : "star")
                                .foregroundStyle(card.isFavorite ? .yellow : .secondary)
                        }
                        .padding()
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                }

                Button {
                    Task { await vm.importFromAPI() }
                } label: {
                    Label("Import 10 from API", systemImage: "arrow.down.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.indigo.gradient, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .foregroundStyle(.white)
                }
                .padding(.top, 8)

                if case .loading = vm.uiState {
                    ProgressView("Loading…").padding(.top, 4)
                }
            }
            .padding()
        }
        .navigationTitle("Home")
    }
}
