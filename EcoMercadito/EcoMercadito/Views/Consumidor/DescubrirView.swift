//
//  DescubrirView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import SwiftUI
import SwiftData

struct DescubrirView: View {
    @Query(filter: #Predicate<OfertaExcedente> { $0.disponible == true }, sort: \OfertaExcedente.fechaLimite, order: .forward)
    private var ofertas: [OfertaExcedente]
    
    @State private var busqueda = ""
    @State private var categoriaFiltro = "Todas"
    
    let categoriasFiltro: [(nombre: String, icono: String)] = [
        ("Todas", "square.grid.2x2.fill"),
        ("Frutas", "leaf.fill"),
        ("Verduras", "carrot.fill"),
        ("Panadería", "birthday.cake.fill"),
        ("Comida Preparada", "fork.knife"),
        ("Lácteos", "cup.and.saucer.fill")
    ]
    
    var ofertasFiltradas: [OfertaExcedente] {
        ofertas.filter { oferta in
            let coincideCategoria = (categoriaFiltro == "Todas") || (oferta.categoriaRaw == categoriaFiltro)
            let coincideTexto = busqueda.isEmpty ||
                oferta.titulo.localizedCaseInsensitiveContains(busqueda) ||
                oferta.municipio.localizedCaseInsensitiveContains(busqueda) ||
                oferta.negocio.localizedCaseInsensitiveContains(busqueda)
            return coincideCategoria && coincideTexto
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 12) {
                    // Buscador
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Buscar comida, panadería o municipio...", text: $busqueda)
                            .foregroundColor(.white)
                            .autocapitalization(.none)
                        if !busqueda.isEmpty {
                            Button(action: { busqueda = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding()
                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(categoriasFiltro, id: \.nombre) { cat in
                                Button(action: { categoriaFiltro = cat.nombre }) {
                                    HStack(spacing: 6) {
                                        Image(systemName: cat.icono)
                                            .font(.caption)
                                        Text(cat.nombre)
                                            .font(.caption)
                                            .fontWeight(.semibold)
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(categoriaFiltro == cat.nombre ? Color.green : Color(red: 0.1, green: 0.1, blue: 0.1))
                                    .foregroundColor(categoriaFiltro == cat.nombre ? .black : .white)
                                    .cornerRadius(20)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    Text("Ofertas Cerca de Ti")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal)
                    
                    if ofertasFiltradas.isEmpty {
                        VStack(spacing: 15) {
                            Spacer()
                            Image(systemName: "basket")
                                .font(.system(size: 60))
                                .foregroundColor(.gray)
                            Text("No hay ofertas disponibles con este filtro.")
                                .foregroundColor(.gray)
                                .font(.headline)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 14) {
                                ForEach(ofertasFiltradas) { oferta in
                                    NavigationLink(destination: DetalleOfertaView(oferta: oferta)) {
                                        OfertaCardView(
                                            titulo: oferta.titulo,
                                            comercio: "\(oferta.negocio) • \(oferta.municipio)",
                                            precio: String(format: "$%.2f", oferta.precioDescuento),
                                            co2: "-\(String(format: "%.1f", oferta.co2Estimado))kg CO₂",
                                            icono: oferta.iconoCategoria
                                        )
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 30)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}
