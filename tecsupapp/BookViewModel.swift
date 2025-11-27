//
//  BookViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//
import Foundation
import FirebaseFirestore
import FirebaseFirestore

class BookViewModel: ObservableObject {

    @Published var books: [Book] = []
    @Published var searchText: String = ""
    private var listener: ListenerRegistration?
    
    
    var filteredBooks: [Book] {
            if searchText.isEmpty {
                return books
            } else {
                return books.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
            }
        }

    init() {
        listenBooks()   // escucha en tiempo real
    }

    func listenBooks() {
        listener = Firestore.firestore()
            .collection("books")
            .addSnapshotListener { snapshot, error in

                if let error = error {
                    print("Error al escuchar libros:", error.localizedDescription)
                    return
                }

                guard let documents = snapshot?.documents else { return }

                self.books = documents.compactMap { doc in
                    try? doc.data(as: Book.self)
                }
            }
    }

    deinit {
        listener?.remove()
    }
}
