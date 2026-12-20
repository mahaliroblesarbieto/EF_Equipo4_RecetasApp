# Recetas App · Evaluación final (EF) · Aula 1

Busca recetas en la API pública de [TheMealDB](https://www.themealdb.com/api.php) y permite guardar
recetas favoritas, sincronizadas en tiempo real con Cloud Firestore.

## Cómo está resuelto

```
RecetasApp/
├─ ContentView.swift              TabView: Recetas y Mis favoritas (inyecta FavoritesViewModel)
├─ ViewModels/RecipesViewModel    P01: LoadState + loadRecipes() async
├─ ViewModels/FavoritesViewModel  P03 add · P04 startListening / stopListening
├─ Models/Recipe, RecipeDTO       Modelo de la app y DTOs Decodable de TheMealDB
├─ Models/FavoriteRecipe          P03: Codable + @DocumentID
├─ Services/RecipeAPIService      searchRecipes(query:) async throws -> [Recipe]
├─ Services/FavoritesService      P03 addDocument(from:) · P04 addSnapshotListener
├─ Views/RecipesView              P01: estados + LazyVGrid + .searchable · P02 NavigationLink
├─ Views/RecipeDetailView         P02 detalle · P03 botón «Agregar a favoritas»
├─ Views/FavoritesView            P04: lista en tiempo real
└─ firestore.rules                P05: reglas de la colección favorites
```

## Antes de ejecutar

1. Agrega el `GoogleService-Info.plist` del proyecto de Firebase de tu equipo a la carpeta
   `RecetasApp` (bundle ID `pe.edu.cibertec.RecetasApp`, target `RecetasApp` marcado).
2. Abre `RecetasApp.xcodeproj` (Xcode 16 o superior) y espera a que descargue
   **firebase-ios-sdk 11.15.0**.
3. Compila con ⌘B y ejecuta con ⌘R: la app debe abrir sin cerrarse.
4. Publica `firestore.rules` en la consola de Firebase (Firestore → Reglas).

> Sin tu `GoogleService-Info.plist` la app se cierra al abrir: es lo esperado.

## Rúbrica (20 puntos)

| # | Pregunta | Puntos |
|---|---|---|
| P01 | Recetas (API): `RecipesViewModel` `@Observable` con estados (cargando, error, datos); `List`/`LazyVGrid` con `AsyncImage`; error con «Reintentar» | 5 |
| P02 | Detalle: `NavigationStack` y `NavigationLink`; foto, nombre, categoría, origen, ingredientes y preparación | 3 |
| P03 | Guardar: `FavoriteRecipe` `Codable` + `@DocumentID`; botón «Agregar a favoritas» con `addDocument(from:)`, sin duplicados | 4 |
| P04 | Mis favoritas: `TabView`; `addSnapshotListener` ordenado por `addedAt`; se actualiza sin recargar; `remove()`; estado vacío | 4 |
| P05 | Reglas y repositorio: `firestore.rules` publicadas; README con integrantes; MVVM y código en inglés | 2 |
| Oral | Pregunta individual sobre el código del equipo | 2 |

## Integrantes

| Código | Apellidos y nombres |
|---|---|
| I202502783 | Espinoza Ferro, Roderick William |
| I202508599 | Quispe Carrillo, Hector Edgardo |
| I202503800 | Ramos Almonacid, Rita Miluska |
| I202504530 | Robles Arbieto, Lucero Mahali |
