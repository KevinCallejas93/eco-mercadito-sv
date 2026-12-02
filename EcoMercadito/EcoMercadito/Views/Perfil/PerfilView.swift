//
//  PerfilView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 16/10/26.
//

import SwiftUI
import SwiftData

struct PerfilView: View {
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    @Query private var todosLosUsuarios: [Usuario]
    @Query private var todasLasOfertas: [OfertaExcedente]
    
    var usuarioActual: Usuario? {
        todosLosUsuarios.first(where: { $0.id.uuidString == idUsuarioLogueado })
    }
    
    var ofertasDelComercio: [OfertaExcedente] {
        guard let id = usuarioActual?.id else { return [] }
        return todasLasOfertas.filter { $0.negocioId == id }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                if let usuario = usuarioActual {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 24) {
                            VStack(spacing: 12) {
                                Image(systemName: usuario.rol == "Comercio" ? "storefront.circle.fill" : "person.circle.fill")
                                    .font(.system(size: 80))
                                    .foregroundColor(.green)
                                
                                Text(usuario.nombre)
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                
                                Text(usuario.correo)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                Text(usuario.rol)
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .padding(.horizontal, 15)
                                    .padding(.vertical, 5)
                                    .background(usuario.rol == "Comercio" ? Color.blue.opacity(0.2) : Color.green.opacity(0.2))
                                    .foregroundColor(usuario.rol == "Comercio" ? .blue : .green)
                                    .cornerRadius(10)
                            }
                            .padding(.top, 25)
                            
                            HStack(spacing: 16) {
                                VStack(spacing: 4) {
                                    Text(usuario.rol == "Comercio" ? "\(ofertasDelComercio.count)" : "\(usuario.rescatesRealizados)")
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    Text(usuario.rol == "Comercio" ? "Ofertas Creadas" : "Rescates")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                                .cornerRadius(15)
                                
                                VStack(spacing: 4) {
                                    let co2Mostrar = usuario.rol == "Comercio"
                                        ? ofertasDelComercio.reduce(0.0) { $0 + ($1.co2Estimado * Double($1.cantidadDisponible)) }
                                        : usuario.co2Ahorrado
                                    
                                    Text(String(format: "%.1f kg", co2Mostrar))
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.green)
                                    Text("CO₂ Evitado")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                                .cornerRadius(15)
                            }
                            .padding(.horizontal, 25)
                            
                        
                            if usuario.rol == "Consumidor" {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Mis Rescates")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    
                                    if usuario.historialRescates.isEmpty {
                                        Text("Aún no has confirmado ningún rescate.")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding()
                                            .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                                            .cornerRadius(12)
                                    } else {
                                        ForEach(usuario.historialRescates, id: \.self) { item in
                                            let partes = item.components(separatedBy: "|")
                                            HStack {
                                                Image(systemName: "checkmark.seal.fill")
                                                    .foregroundColor(.green)
                                                    .font(.title3)
                                                VStack(alignment: .leading, spacing: 3) {
                                                    Text(partes.indices.contains(0) ? partes[0] : item)
                                                        .font(.subheadline)
                                                        .fontWeight(.semibold)
                                                        .foregroundColor(.white)
                                                    if partes.indices.contains(1) {
                                                        Text(partes[1])
                                                            .font(.caption)
                                                            .foregroundColor(.gray)
                                                    }
                                                }
                                                Spacer()
                                                VStack(alignment: .trailing, spacing: 3) {
                                                    if partes.indices.contains(2) {
                                                        Text(partes[2])
                                                            .font(.subheadline)
                                                            .fontWeight(.bold)
                                                            .foregroundColor(.green)
                                                    }
                                                    if partes.indices.contains(3) {
                                                        Text(partes[3])
                                                            .font(.caption2)
                                                            .foregroundColor(.gray)
                                                    }
                                                }
                                            }
                                            .padding()
                                            .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                                            .cornerRadius(12)
                                        }
                                    }
                                }
                                .padding(.horizontal, 25)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Image(systemName: "bolt.batteryblock.fill")
                                        .foregroundColor(.green)
                                    Text("Auditoría Green iOS Activa")
                                        .font(.footnote)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                }
                                Text("Modo OLED #000000 • Persistencia Offline-First SwiftData • 0 MB imágenes rasterizadas")
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.06, green: 0.1, blue: 0.06))
                            .cornerRadius(12)
                            .padding(.horizontal, 25)
                            
                            Button(action: { idUsuarioLogueado = "" }) {
                                HStack {
                                    Image(systemName: "rectangle.portrait.and.arrow.right")
                                    Text("Cerrar sesión")
                                }
                                .font(.headline)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red.opacity(0.1))
                                .cornerRadius(10)
                            }
                            .padding(.horizontal, 25)
                            .padding(.bottom, 30)
                        }
                    }
                } else {
                    VStack(spacing: 15) {
                        Text("Sesión no encontrada")
                            .foregroundColor(.gray)
                        Button("Volver al inicio") { idUsuarioLogueado = "" }
                            .foregroundColor(.green)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}
