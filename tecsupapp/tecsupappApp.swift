//
//  tecsupappApp.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import SwiftUI
import FirebaseCore


@main
struct tecsupappApp: App {
    
    init (){
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}
