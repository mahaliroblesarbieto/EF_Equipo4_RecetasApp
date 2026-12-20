import SwiftUI

// Dos pestañas: Recetas desde la API (P01) y Mis favoritas en Firestore (P04)
struct ContentView: View {
    @State private var favorites = FavoritesViewModel()

    var body: some View {
        TabView {
            RecipesView()
                .tabItem { Label("Recetas", systemImage: "fork.knife") }
            FavoritesView()
                .tabItem { Label("Mis favoritas", systemImage: "heart.fill") }
        }
        .environment(favorites)
        // P04: el listener vive mientras la app está abierta
        .task { favorites.startListening() }
        .onDisappear { favorites.stopListening() }
        .alert("Error", isPresented: Binding(
            get: { favorites.errorMessage != nil },
            set: { if !$0 { favorites.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(favorites.errorMessage ?? "")
        }
    }
}

#Preview {
    ContentView()
}
