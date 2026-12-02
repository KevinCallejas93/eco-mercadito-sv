//
//  DashboardComercioView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import SwiftUI
import SwiftData

struct DashboardComercioView: View {
    @Environment(\.modelContext) private var contexto
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    
    @Query(sort: \OfertaExcedente.fechaLimite, order: .forward) private var todasLasOfertas: [OfertaExcedente]
    @Query private var todosLosUsuarios: [Usuario]
    
    @State private var mostrarCrearOferta = false
    
    var usuarioActual: Usuario? {
        todosLosUsuarios.first(where: { $0.id.uuidString == idUsuarioLogueado })
    }
    
    var misOfertas: [OfertaExcedente] {
        guard let userId = usuarioActual?.id else { return todasLasOfertas }
        return todasLasOfertas.filter { $0.negocioId == userId }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(usuarioActual?.nombre ?? "Mi Comercio")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            Text("Panel de Gestión de Excedentes")
                                .font(.caption)
                                .foregroundColor(.green)
                        }
                        Spacer()
                        Button(action: { mostrarCrearOferta = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 32))
                                .foregroundColor(.green)
                        }
                    }
                    .padding()
                    
                    if misOfertas.isEmpty {
                        VStack(spacing: 15) {
                            Spacer()
                            Image(systemName: "storefront")
                                .font(.system(size: 60))
                                .foregroundColor(.gray)
                            Text("Aún no tienes ofertas publicadas.")
                                .foregroundColor(.gray)
                                .font(.headline)
                            Text("Toca el botón + para publicar tu primer excedente sin usar imágenes pesadas.")
                                .foregroundColor(.gray)
                                .font(.subheadline)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 15) {
                                ForEach(misOfertas) { oferta in
                                    VStack(spacing: 10) {
                                        OfertaCardView(
                                            titulo: oferta.titulo,
                                            comercio: "\(oferta.municipio) • \(oferta.cantidadDisponible) disp.",
                                            precio: String(format: "$%.2f", oferta.precioDescuento),
                                            co2: oferta.disponible ? "Activa" : "Agotada",
                                            icono: oferta.iconoCategoria,
                                            estaActiva: oferta.disponible
                                        )
                                        
                                        // Interruptor booleano ultraligero (1 bit)
                                        HStack {
                                            Text("Estado en catálogo:")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                            Spacer()
                                            Toggle("", isOn: Binding(
                                                get: { oferta.disponible },
                                                set: { nuevoValor in
                                                    oferta.disponible = nuevoValor
                                                    try? contexto.save()
                                                }
                                            ))
                                            .labelsHidden()
                                            .tint(.green)
                                        }
                                        .padding(.horizontal, 12)
                                        .padding(.bottom, 8)
                                    }
                                    .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                                    .cornerRadius(15)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    Spacer(minLength: 20)
                }
            }
            .sheet(isPresented: $mostrarCrearOferta) {
                CrearOfertaView()
            }
        }
    }
}
