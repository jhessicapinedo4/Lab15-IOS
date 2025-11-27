//
//  BookListView.swift
//  tecsupapp
//

import SwiftUI
import FirebaseAuth

struct BookListView: View {
    
    @StateObject private var viewModel = BookViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        
        NavigationStack {
            List(viewModel.filteredBooks) { book in
                NavigationLink {
                    // print("ir a pantalla detalle")
                } label: {
                    HStack {
                        AsyncImage(url: URL(string: book.imageUrl)) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 50, height: 70)
                        .cornerRadius(5)
                        .clipped()

                        VStack(alignment: .leading) {
                            Text(book.title).font(.headline)
                            Text(book.author).font(.subheadline)
                            Text(book.genre).font(.caption).foregroundStyle(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Libros")
            .searchable(text: $viewModel.searchText, prompt: "Buscar por título...")
            
            // boton para salir
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Salir", systemImage: "arrow.right") {
                        do {
                            try Auth.auth().signOut()
                            dismiss()
                        } catch {
                            print("Error al cerrar sesión:", error.localizedDescription)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    BookListView()
}
