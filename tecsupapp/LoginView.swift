//
//  LoginView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import SwiftUI

struct RoundButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(Color.white)
            .cornerRadius(12)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .padding(.horizontal)
    }
}

struct LoginView: View {
    
    @StateObject private var viewModel = LoginViewModel()
    @State private var goToBook = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .padding(.bottom, 10)
                Text("Iniciar Sesión").font(.largeTitle).padding()
                TextField("Correo", text: $viewModel.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .textCase(nil)
                    .padding()
                SecureField("Contraseña", text: $viewModel.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .textCase(nil)
                    .padding()
                Button(action: viewModel.login) {
                    Text("Iniciar sesion")
                      //  .frame(maxWidth: .infinity)
                       // .padding()
                      //  .background(RoundedRectangle(cornerRadius: 8).stroke())
                }
                .buttonStyle(RoundButtonStyle())
                .padding()
                
               
                
                NavigationLink(destination: RegisterView()) {
                    Text("¿No tienes cuenta? Regístrate")
                        .foregroundColor(.blue)
                        .padding(.top, 10)
                }
                
                .navigationDestination(isPresented: $goToBook) {
                    BookListView()
                }
                
            }
            .padding()
            .alert(isPresented: $viewModel.showAlert) {
                            Alert(title: Text("Error al iniciar sesion"), message: Text(viewModel.alertMessage), dismissButton: .default(Text("Ok")))
                        }
                        .fullScreenCover(isPresented: $viewModel.isAuthenticated) {
                            // Vista protegida al iniciar sesión
                            BookListView()
                        }
        }
    }
}



#Preview {
    LoginView()
}
