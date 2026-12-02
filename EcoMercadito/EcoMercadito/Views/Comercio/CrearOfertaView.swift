//
//  RegistroView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 14/10/26.
//

import SwiftUI
import SwiftData

struct CrearOfertaView: View {
    @Environment(\.modelContext) private var contexto
    @Environment(\.dismiss) var dismiss
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    @Query private var usuarios: [Usuario]
    
    @State private var titulo = ""
    @State private var categoria = "Panadería"
    @State private var departamento = "San Salvador"
    @State private var municipio = "San Salvador"
    @State private var precioOriginal = ""
    @State private var precioDescuento = ""
    @State private var cantidad = 1
    @State private var telefono = ""
    @State private var horasVigencia = 4
    
    @State private var mostrarAlerta = false
    @State private var mensajeError = ""
    
    let categorias = ["Panadería", "Frutas", "Verduras", "Comida Preparada", "Lácteos"]
    
    let municipiosPorDepartamento: [String: [String]] = [
        "San Salvador": ["San Salvador", "Soyapango", "Mejicanos", "Apopa", "Ilopango"],
        "La Libertad": ["Santa Tecla", "Antiguo Cuscatlán", "Zaragoza", "Colón", "La Libertad"],
        "Santa Ana": ["Santa Ana", "Chalchuapa", "Metapán"],
        "San Miguel": ["San Miguel", "Chinameca", "Ciudad Barrios"],
        "Sonsonate": ["Sonsonate", "Izalco", "Acajutla"],
        "Usulután": ["Usulután", "Santiago de María", "Jiquilisco"]
    ]
    
    var departamentos: [String] {
        Array(municipiosPorDepartamento.keys).sorted()
    }
    
    var municipiosDisponibles: [String] {
        municipiosPorDepartamento[departamento] ?? ["San Salvador"]
    }
    
    var comercioActual: Usuario? {
        usuarios.first { $0.id.uuidString == idUsuarioLogueado }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        
                        VStack(spacing: 8) {
                            Image(systemName: iconoPorCategoria(categoria))
                                .font(.system(size: 44))
                                .foregroundColor(.green)
                            Text("Ícono Vectorial SF Symbol (\(categoria))")
                                .font(.caption)
                                .foregroundColor(.green)
                            Text("0 MB • Renderizado GPU nativo")
                                .font(.caption2)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.08, green: 0.12, blue: 0.08))
                        .cornerRadius(12)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.green.opacity(0.3), lineWidth: 1))
                        
                        
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Título de la oferta")
                                .font(.footnote)
                                .foregroundColor(.gray)
                            TextField("Ej. 3 Porciones de Lasaña", text: $titulo)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                .cornerRadius(10)
                            
                            Text("Categoría")
                                .font(.footnote)
                                .foregroundColor(.gray)
                            Picker("Categoría", selection: $categoria) {
                                ForEach(categorias, id: \.self) { cat in
                                    Text(cat).tag(cat)
                                }
                            }
                            .tint(.green)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                            .cornerRadius(10)
                            
                            
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Departamento")
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                    Picker("Departamento", selection: $departamento) {
                                        ForEach(departamentos, id: \.self) { dep in
                                            Text(dep).tag(dep)
                                        }
                                    }
                                    .tint(.green)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                    .cornerRadius(10)
                                    .onChange(of: departamento) { _, nuevoDep in
                                        if let primero = municipiosPorDepartamento[nuevoDep]?.first {
                                            municipio = primero
                                        }
                                    }
                                }
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Municipio")
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                    Picker("Municipio", selection: $municipio) {
                                        ForEach(municipiosDisponibles, id: \.self) { mun in
                                            Text(mun).tag(mun)
                                        }
                                    }
                                    .tint(.green)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                    .cornerRadius(10)
                                }
                            }
                            
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Precio Original ($)")
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                    TextField("5.00", text: $precioOriginal)
                                        .keyboardType(.decimalPad)
                                        .foregroundColor(.white)
                                        .padding()
                                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                        .cornerRadius(10)
                                }
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Precio Rescate ($)")
                                        .font(.footnote)
                                        .foregroundColor(.green)
                                    TextField("2.50", text: $precioDescuento)
                                        .keyboardType(.decimalPad)
                                        .foregroundColor(.white)
                                        .padding()
                                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                        .cornerRadius(10)
                                }
                            }
                            
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Cantidad")
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                    Stepper("\(cantidad)", value: $cantidad, in: 1...50)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 10)
                                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                        .cornerRadius(10)
                                }
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Teléfono (WhatsApp)")
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                    TextField("Ej. 70000000", text: $telefono)
                                        .keyboardType(.phonePad)
                                        .foregroundColor(.white)
                                        .padding()
                                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                        .cornerRadius(10)
                                }
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Vigencia de retiro (horas)")
                                    .font(.footnote)
                                    .foregroundColor(.gray)
                                Stepper("\(horasVigencia) horas restantes", value: $horasVigencia, in: 1...24)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 10)
                                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                    .cornerRadius(10)
                            }
                        }
                        
                        Button(action: { guardarOferta() }) {
                            Text("Publicar Oferta")
                                .font(.headline)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .cornerRadius(10)
                        }
                        .padding(.top, 10)
                    }
                    .padding()
                }
            }
            .navigationTitle("Nueva Oferta")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") { dismiss() }
                        .foregroundColor(.green)
                }
            }
            .alert("Verifica los datos", isPresented: $mostrarAlerta) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(mensajeError)
            }
        }
    }
    
    func iconoPorCategoria(_ cat: String) -> String {
        switch cat {
        case "Frutas": return "leaf.fill"
        case "Verduras": return "carrot.fill"
        case "Panadería": return "birthday.cake.fill"
        case "Comida Preparada": return "fork.knife"
        case "Lácteos": return "cup.and.saucer.fill"
        default: return "takeoutbox.fill"
        }
    }
    
    func guardarOferta() {
        guard let comercio = comercioActual else {
            mensajeError = "No se encontró la sesión del comercio activo."
            mostrarAlerta = true
            return
        }
        
        let tituloLimpio = titulo.trimmingCharacters(in: .whitespaces)
        let telLimpio = telefono.trimmingCharacters(in: .whitespaces)
        
        guard !tituloLimpio.isEmpty,
              let orig = Double(precioOriginal),
              let desc = Double(precioDescuento),
              desc < orig,
              telLimpio.count >= 8 else {
            mensajeError = "Asegúrate de llenar el título, que el precio de rescate sea menor al original y escribir un teléfono válido de 8 dígitos."
            mostrarAlerta = true
            return
        }
        
        let ubicacionCompleta = "\(municipio), \(departamento)"
        let fechaExpira = Calendar.current.date(byAdding: .hour, value: horasVigencia, to: Date()) ?? Date().addingTimeInterval(14400)
        
        let nueva = OfertaExcedente(
            negocioId: comercio.id,
            titulo: tituloLimpio,
            negocio: comercio.nombre,
            municipio: ubicacionCompleta,
            categoriaRaw: categoria,
            precioOriginal: orig,
            precioDescuento: desc,
            cantidadDisponible: cantidad,
            contactoTelefono: telLimpio,
            fechaLimite: fechaExpira,
            disponible: true
        )
        
        contexto.insert(nueva)
        
        do {
            try contexto.save()
            dismiss()
        } catch {
            mensajeError = "Error al guardar la oferta: \(error.localizedDescription)"
            mostrarAlerta = true
        }
    }
}
