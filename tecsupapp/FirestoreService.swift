//
//  FirestoreService.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import Foundation
import FirebaseFirestore

final class FirestoreService {
    static let shared = FirestoreService()
    private init() {}
    
    private var db = Firestore.firestore()
    
    func saveUser(_ user: UserModel, uid: String, completion: @escaping (Result<Void, Error>) -> Void) {
        do {
            let data = try Firestore.Encoder().encode(user)
            db.collection("users").document(uid).setData(data) { error in
                if let e = error { completion(.failure(e)); return }
                completion(.success(()))
            }
        } catch {
            completion(.failure(error))
        }
    }
}
