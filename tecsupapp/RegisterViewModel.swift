//
//  RegisterViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

@MainActor
class RegisterViewModel: ObservableObject {
    
    // Datos del formulario
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var dni = ""
    @Published var birthDate = Date()
    @Published var email = ""
    @Published var password = ""
    
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var alertMessage = ""
    @Published var isRegisteredAndAuthenticated = false
    
    func register() {
        // validaciones básicas
        guard !firstName.isEmpty,
              !lastName.isEmpty,
              !dni.isEmpty,
              !email.isEmpty,
              !password.isEmpty else {
            alertMessage = "Completa todos los campos."
            showAlert = true
            return
        }
        
        isLoading = true
        
        // 1) Crear usuario en Firebase Authentication
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false
                
                if let err = error {
                    self.alertMessage = err.localizedDescription
                    self.showAlert = true
                    return
                }
                
                guard let user = result?.user else {
                    self.alertMessage = "No se pudo obtener usuario."
                    self.showAlert = true
                    return
                }
                
                let uid = user.uid
                
                // 2) Construir el UserModel y guardarlo en Firestore con document id = uid
                let newUser = UserModel(
                    id: uid,
                    firstName: self.firstName,
                    lastName: self.lastName,
                    dni: self.dni,
                    birthDate: self.birthDate,
                    email: self.email,
                    createdAt: Date(),
                    updatedAt: nil
                )
                
                FirestoreService.shared.saveUser(newUser, uid: uid) { saveResult in
                    DispatchQueue.main.async {
                        switch saveResult {
                        case .success():
                            // 3) Usuario registrado y perfil creado -> marcar autenticado
                            self.isRegisteredAndAuthenticated = true
                        case .failure(let saveError):
                            // Ocurrió un error guardando el perfil; podrías eliminar el usuario de Auth si quieres
                            self.alertMessage = "Error guardando perfil: \(saveError.localizedDescription)"
                            self.showAlert = true
                        }
                    }
                }
            }
        }
    }
}
