//
//  BookModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import Foundation
import FirebaseFirestore

struct Book: Identifiable, Codable {
    @DocumentID var id: String?
    
    let title: String
    let author: String
    let genre: String
    let description: String
    let imageUrl: String

}
