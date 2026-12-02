//
//  MainTabView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import SwiftUI
import SwiftData

struct MainTabView: View {
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    @Query private var todosLosUsuarios: [Usuario]
    @State private var tabSeleccionado = 0
    
    var usuarioActual: Usuario? {
        todosLosUsuarios.first(where: { $0.id.uuidString == idUsuarioLogueado })
    }
    
    var esComercio: Bool {
        usuarioActual?.rol == "Comercio"
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color.black.ignoresSafeArea()
                
                Group {
                    if esComercio {
                        if tabSeleccionado == 0 {
                            DashboardComercioView()
                        } else {
                            PerfilView()
                        }
                    } else {
                        if tabSeleccionado == 0 {
                            DescubrirView()
                        } else {
                            PerfilView()
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.bottom, 65)
                
                CustomTabBar(tabSeleccionado: $tabSeleccionado, esComercio: esComercio)
            }
            .navigationBarBackButtonHidden(true)
            .onAppear {
                tabSeleccionado = 0
            }
        }
    }
}

struct CustomTabBar: View {
    @Binding var tabSeleccionado: Int
    var esComercio: Bool
    
    var body: some View {
        HStack {
            Spacer()
            if esComercio {
                TabBarButton(icono: "storefront.fill", titulo: "Mi Comercio", id: 0, tabSeleccionado: $tabSeleccionado)
            } else {
                TabBarButton(icono: "leaf.fill", titulo: "Descubrir", id: 0, tabSeleccionado: $tabSeleccionado)
            }
            Spacer()
            TabBarButton(icono: "person.fill", titulo: "Perfil", id: 1, tabSeleccionado: $tabSeleccionado)
            Spacer()
        }
        .padding(.horizontal, 30)
        .padding(.top, 12)
        .padding(.bottom, 22)
        .background(Color.black)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.15)),
            alignment: .top
        )
    }
}

struct TabBarButton: View {
    var icono: String
    var titulo: String
    var id: Int
    @Binding var tabSeleccionado: Int
    
    var body: some View {
        Button(action: {
            tabSeleccionado = id
        }) {
            VStack(spacing: 5) {
                Image(systemName: icono)
                    .font(.system(size: 22))
                Text(titulo)
                    .font(.caption2)
                    .fontWeight(.bold)
            }
            .foregroundColor(tabSeleccionado == id ? .green : .gray)
        }
    }
}
