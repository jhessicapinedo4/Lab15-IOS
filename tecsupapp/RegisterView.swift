//
//  RegisterView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import SwiftUI

struct RegisterView: View {
    @StateObject private var vm = RegisterViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                   
                    
                    TextField("Nombre", text: $vm.firstName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    TextField("Apellido", text: $vm.lastName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    TextField("DNI", text: $vm.dni)
                        .keyboardType(.numberPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    DatePicker("Fecha de Nacimiento", selection: $vm.birthDate, displayedComponents: .date)
                        .datePickerStyle(.compact)
                    
                    TextField("Correo", text: $vm.email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                    
                    SecureField("Contraseña", text: $vm.password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button(action: { vm.register() }) {
                        if vm.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            Text("Registrar")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(RoundedRectangle(cornerRadius: 8).fill(Color.blue))
                                .foregroundColor(.white)
                        }
                    }
                    .disabled(vm.isLoading)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Registro")
            .alert(isPresented: $vm.showAlert) {
                Alert(title: Text("Error"), message: Text(vm.alertMessage), dismissButton: .default(Text("Ok")))
            }
            // Cuando se registra y crea perfil, navegamos automáticamente (igual que login)
            .fullScreenCover(isPresented: $vm.isRegisteredAndAuthenticated) {
                BookListView()   // pantalla destino
            }
        }
    }
}
#Preview {
    RegisterView()
}
