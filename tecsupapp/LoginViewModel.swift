//
//  LoginViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import Foundation
import FirebaseAuth
import Combine

@MainActor
class LoginViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published var showAlert = false
    @Published var alertMessage: String = ""
    private var authStateHandle: AuthStateDidChangeListenerHandle?
    
    init() {
        // Observador del estado de autenticación
        authStateHandle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.isAuthenticated = (user != nil)
            }
        }
    }
    
    deinit {
        if let handle = authStateHandle {
            Auth.auth().removeStateDidChangeListener(handle)
        }
    }
    
    // email y password
    func login() {
        // validaciones básicas
        guard !email.isEmpty, !password.isEmpty else {
            alertMessage = "Ingresa email y contraseña."
            showAlert = true
            return
        }
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                if let err = error {
                    self?.alertMessage = err.localizedDescription
                    self?.showAlert = true
                    self?.isAuthenticated = false
                    return
                }
                // login exitoso
                self?.isAuthenticated = (result?.user != nil)
            }
        }
    }
    
    
    
    // CERRAR SESIÓN
    func signOut() {
        do {
            try Auth.auth().signOut()
            isAuthenticated = false
        } catch {
            alertMessage = "No se pudo cerrar sesión: \(error.localizedDescription)"
            showAlert = true
        }
    }
}
