


import SwiftUI
import SwiftData

struct RegistroView: View {
    @Environment(\.modelContext) private var contexto
    @Environment(\.dismiss) var dismiss
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    @Query private var usuariosExistentes: [Usuario]
    
    @State private var nombre = ""
    @State private var correo = ""
    @State private var password = ""
    @State private var rolSeleccionado = "Consumidor"
    @State private var mostrarAlerta = false
    @State private var mensajeError = ""
    
    let roles = ["Consumidor", "Comercio"]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 25) {
                    VStack(spacing: 10) {
                        Image(systemName: "person.badge.plus")
                            .font(.system(size: 40))
                            .foregroundColor(.green)
                        
                        Text("Crea tu cuenta")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Únete a EcoMercadito SV y reduce el desperdicio.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 20)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text(rolSeleccionado == "Comercio" ? "Nombre del Comercio" : "Nombre completo")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        HStack {
                            Image(systemName: rolSeleccionado == "Comercio" ? "storefront" : "person")
                                .foregroundColor(.gray)
                            TextField(rolSeleccionado == "Comercio" ? "Ej. Panadería La Espiga" : "Ej. Juan Pérez", text: $nombre)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(10)
                        
                        Text("Correo electrónico")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        HStack {
                            Image(systemName: "envelope")
                                .foregroundColor(.gray)
                            TextField("tu@correo.com", text: $correo)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                                .autocorrectionDisabled(true)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(10)
                        
                        Text("Contraseña")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        HStack {
                            Image(systemName: "lock")
                                .foregroundColor(.gray)
                            SecureField("Mínimo 4 caracteres", text: $password)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(10)
                        
                        Text("¿Cómo usarás la app?")
                            .foregroundColor(.gray)
                            .font(.footnote)
                            .padding(.top, 5)
                        
                        Picker("Rol", selection: $rolSeleccionado) {
                            ForEach(roles, id: \.self) { rol in
                                Text(rol).tag(rol)
                            }
                        }
                        .pickerStyle(.segmented)
                        .colorMultiply(.green)
                    }
                    
                    Button(action: { registrarUsuario() }) {
                        Text("Registrarme")
                            .font(.headline)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(10)
                    }
                    .padding(.top, 10)
                    
                    Button(action: { dismiss() }) {
                        HStack {
                            Text("¿Ya tienes una cuenta?")
                                .foregroundColor(.gray)
                            Text("Inicia sesión")
                                .fontWeight(.bold)
                                .foregroundColor(.green)
                        }
                        .font(.footnote)
                    }
                    .padding(.bottom, 20)
                }
                .padding(.horizontal, 25)
            }
        }
        .alert("Aviso de Registro", isPresented: $mostrarAlerta) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(mensajeError)
        }
        .navigationBarHidden(true)
    }
    
    func esCorreoValido(_ email: String) -> Bool {
        let regex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,64}$"#
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }
    
    func registrarUsuario() {
        let nombreLimpio = nombre.trimmingCharacters(in: .whitespaces)
        let correoLimpio = correo.trimmingCharacters(in: .whitespaces).lowercased()
        
        guard !nombreLimpio.isEmpty else {
            mensajeError = "Por favor ingresa tu nombre o el nombre del comercio."
            mostrarAlerta = true
            return
        }
        
        guard esCorreoValido(correoLimpio) else {
            mensajeError = "Ingresa un correo válido con dominio completo (ej. usuario@gmail.com)."
            mostrarAlerta = true
            return
        }
        
        guard !usuariosExistentes.contains(where: { $0.correo.lowercased() == correoLimpio }) else {
            mensajeError = "Este correo electrónico ya está registrado. Inicia sesión o usa otro correo."
            mostrarAlerta = true
            return
        }
        
        guard password.count >= 4 else {
            mensajeError = "La contraseña debe tener al menos 4 caracteres."
            mostrarAlerta = true
            return
        }
        
        let nuevoUsuario = Usuario(
            id: UUID(),
            nombre: nombreLimpio,
            correo: correoLimpio,
            password: password,
            rol: rolSeleccionado
        )
        
        contexto.insert(nuevoUsuario)
        
        do {
            try contexto.save()
            idUsuarioLogueado = nuevoUsuario.id.uuidString
        } catch {
            mensajeError = "No se pudo guardar en SwiftData: \(error.localizedDescription)"
            mostrarAlerta = true
        }
    }
}

struct RegistroView_Previews: PreviewProvider {
    static var previews: some View {
        RegistroView()
            .modelContainer(for: [Usuario.self, OfertaExcedente.self], inMemory: true)
    }
}
