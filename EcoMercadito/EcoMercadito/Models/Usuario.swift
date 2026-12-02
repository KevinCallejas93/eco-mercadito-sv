//
//  Usuario.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import Foundation
import SwiftData

@Model
class Usuario {
    @Attribute(.unique) var id: UUID
    var nombre: String
    var correo: String
    var password: String
    var rol: String
    var rescatesRealizados: Int
    var co2Ahorrado: Double
    var historialRescates: [String]
    
    init(
        id: UUID = UUID(),
        nombre: String,
        correo: String,
        password: String,
        rol: String,
        rescatesRealizados: Int = 0,
        co2Ahorrado: Double = 0.0,
        historialRescates: [String] = []
    ) {
        self.id = id
        self.nombre = nombre
        self.correo = correo
        self.password = password
        self.rol = rol
        self.rescatesRealizados = rescatesRealizados
        self.co2Ahorrado = co2Ahorrado
        self.historialRescates = historialRescates
    }
}
