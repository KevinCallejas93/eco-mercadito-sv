//
//  OfertaExcedente.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import Foundation
import SwiftData

@Model
class OfertaExcedente {
    @Attribute(.unique) var id: UUID
    var negocioId: UUID
    var titulo: String
    var negocio: String
    var municipio: String
    var categoriaRaw: String
    var precioOriginal: Double
    var precioDescuento: Double
    var cantidadDisponible: Int
    var contactoTelefono: String
    var fechaLimite: Date
    var disponible: Bool
    
    init(
        id: UUID = UUID(),
        negocioId: UUID,
        titulo: String,
        negocio: String,
        municipio: String,
        categoriaRaw: String,
        precioOriginal: Double,
        precioDescuento: Double,
        cantidadDisponible: Int,
        contactoTelefono: String,
        fechaLimite: Date,
        disponible: Bool = true
    ) {
        self.id = id
        self.negocioId = negocioId
        self.titulo = titulo
        self.negocio = negocio
        self.municipio = municipio
        self.categoriaRaw = categoriaRaw
        self.precioOriginal = precioOriginal
        self.precioDescuento = precioDescuento
        self.cantidadDisponible = cantidadDisponible
        self.contactoTelefono = contactoTelefono
        self.fechaLimite = fechaLimite
        self.disponible = disponible
    }
    
    
    var iconoCategoria: String {
        switch categoriaRaw {
        case "Frutas": return "leaf.fill"
        case "Verduras": return "carrot.fill"
        case "Panadería": return "birthday.cake.fill"
        case "Comida Preparada": return "fork.knife"
        case "Lácteos": return "cup.and.saucer.fill"
        default: return "takeoutbox.fill"
        }
    }
    
    
    var porcentajeDescuento: Int {
        guard precioOriginal > 0, precioDescuento < precioOriginal else { return 0 }
        let ahorro = ((precioOriginal - precioDescuento) / precioOriginal) * 100
        return Int(ahorro.rounded())
    }
    
    
    var co2Estimado: Double {
        switch categoriaRaw {
        case "Comida Preparada": return 2.1
        case "Lácteos": return 1.8
        case "Panadería": return 1.2
        case "Frutas", "Verduras": return 0.8
        default: return 1.5
        }
    }
    
    
    var tiempoRestanteTexto: String {
        let diferencia = Int(fechaLimite.timeIntervalSinceNow)
        if diferencia <= 0 { return "Por expirar" }
        let horas = diferencia / 3600
        let minutos = (diferencia % 3600) / 60
        if horas > 0 {
            return "\(horas)h \(minutos)m"
        } else {
            return "\(minutos)m"
        }
    }
}
