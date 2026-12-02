//
//  EcoMercaditoApp.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 19/9/26.
//

import SwiftUI
import SwiftData

@main
struct EcoMercaditoApp: App {
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    @State private var mostrarSplash = true

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([Usuario.self, OfertaExcedente.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            // Si el esquema local antiguo choca con el nuevo modelo, recrea la BD limpia
            let url = config.url
            try? FileManager.default.removeItem(at: url)
            return try! ModelContainer(for: schema, configurations: [config])
        }
    }()

    var body: some Scene {
        WindowGroup {
            ZStack {
                if mostrarSplash {
                    SplashScreenView(mostrarSplash: $mostrarSplash)
                } else if idUsuarioLogueado.isEmpty {
                    LoginView()
                } else {
                    MainTabView()
                }
            }
            .preferredColorScheme(.dark)
        }
        .modelContainer(sharedModelContainer)
    }
}
