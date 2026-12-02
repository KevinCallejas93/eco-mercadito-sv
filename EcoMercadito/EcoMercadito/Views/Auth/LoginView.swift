//
//  LoginView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import SwiftUI
import SwiftData

struct LoginView: View {
    @Environment(\.modelContext) private var contexto
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    
    @State private var email = ""
    @State private var password = ""
    @State private var isPasswordVisible = false
    @State private var mostrarError = false
    @State private var mensajeAlerta = ""

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        VStack(spacing: 10) {
                            Image(systemName: "leaf.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.green)
                            
                            Text("Bienvenido a EcoMercadito")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Text("Inicia sesión para reducir tu huella.")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 40)
                        .padding(.bottom, 15)
                        
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Email")
                                .foregroundColor(.gray)
                                .font(.footnote)
                            
                            HStack {
                                Image(systemName: "envelope")
                                    .foregroundColor(.gray)
                                TextField("tu@correo.com", text: $email)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                            .cornerRadius(10)

                            Text("Contraseña")
                                .foregroundColor(.gray)
                                .font(.footnote)
                                .padding(.top, 5)
                            
                            HStack {
                                Image(systemName: "lock")
                                    .foregroundColor(.gray)
                                
                                if isPasswordVisible {
                                    TextField("Ingresa tu contraseña", text: $password)
                                        .foregroundColor(.white)
                                } else {
                                    SecureField("Ingresa tu contraseña", text: $password)
                                        .foregroundColor(.white)
                                }
                                
                                Spacer()
                                
                                Button(action: { isPasswordVisible.toggle() }) {
                                    Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding()
                            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                            .cornerRadius(10)
                            
                            HStack {
                                Spacer()
                                Button("¿Olvidaste tu contraseña?") {
                                    mensajeAlerta = "Por seguridad Offline-First, la recuperación se gestiona localmente desde tu dispositivo."
                                    mostrarError = true
                                }
                                .font(.footnote)
                                .foregroundColor(.green)
                            }
                        }

                        VStack(spacing: 15) {
                            Button(action: { iniciarSesion() }) {
                                HStack {
                                    Text("Ingresar")
                                    Image(systemName: "arrow.right")
                                }
                                .font(.headline)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .cornerRadius(10)
                            }

                            NavigationLink(destination: RegistroView()) {
                                Text("Crear cuenta")
                                    .font(.headline)
                                    .foregroundColor(.green)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.black)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color(red: 0.2, green: 0.2, blue: 0.2), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.top, 10)
                    }
                    .padding(.horizontal, 25)
                }
            }
            .alert("Aviso", isPresented: $mostrarError) {
                Button("Entendido", role: .cancel) { }
            } message: {
                Text(mensajeAlerta)
            }
            .preferredColorScheme(.dark)
        }
    }
    
    func iniciarSesion() {
        let descriptor = FetchDescriptor<Usuario>()
        do {
            let usuariosGuardados = try contexto.fetch(descriptor)
            if let usuarioEncontrado = usuariosGuardados.first(where: {
                $0.correo.lowercased() == email.trimmingCharacters(in: .whitespaces).lowercased() &&
                $0.password == password
            }) {
                idUsuarioLogueado = usuarioEncontrado.id.uuidString
            } else {
                mensajeAlerta = "El correo o la contraseña son incorrectos. Verifica tus datos o crea una cuenta nueva."
                mostrarError = true
            }
        } catch {
            mensajeAlerta = "Error al acceder a la base de datos local SwiftData."
            mostrarError = true
        }
    }
}
