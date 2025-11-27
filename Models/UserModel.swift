//
//  UserModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import Foundation
import FirebaseFirestore

struct UserModel: Identifiable, Codable {
    @DocumentID var id: String?    // Será el uid al guardarlo
    var firstName: String
    var lastName: String
    var dni: String
    var birthDate: Date
    var email: String
    var createdAt: Date = Date()
    var updatedAt: Date? = nil
}

