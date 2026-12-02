//
//  DetalleOfertaView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import SwiftUI
import SwiftData

struct DetalleOfertaView: View {
    @Environment(\.modelContext) private var contexto
    @Environment(\.dismiss) var dismiss
    @AppStorage("idUsuarioLogueado") private var idUsuarioLogueado = ""
    @Query private var todosLosUsuarios: [Usuario]
    
    var oferta: OfertaExcedente
    @State private var cantidadARescatar = 1
    @State private var pedirConfirmacion = false
    @State private var rescateExitoso = false
    
    var usuarioActual: Usuario? {
        todosLosUsuarios.first(where: { $0.id.uuidString == idUsuarioLogueado })
    }
    
    var precioTotal: Double {
        oferta.precioDescuento * Double(cantidadARescatar)
    }
    
    var co2Total: Double {
        oferta.co2Estimado * Double(cantidadARescatar)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.title2)
                                .fontWeight(.medium)
                                .foregroundColor(.green)
                        }
                        Spacer()
                        Text(oferta.categoriaRaw)
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.green.opacity(0.15))
                            .foregroundColor(.green)
                            .cornerRadius(20)
                    }
                    .padding(.top, 10)
                    .padding(.horizontal, 20)

                    ZStack(alignment: .topTrailing) {
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color(red: 0.08, green: 0.08, blue: 0.08))
                            .frame(height: 180)
                            .overlay(
                                VStack(spacing: 10) {
                                    Image(systemName: oferta.iconoCategoria)
                                        .font(.system(size: 60))
                                        .foregroundColor(.green)
                                    if oferta.porcentajeDescuento > 0 {
                                        Text("-\(oferta.porcentajeDescuento)% DE AHORRO")
                                            .font(.caption2)
                                            .fontWeight(.bold)
                                            .foregroundColor(.green)
                                    }
                                }
                            )

                        HStack(spacing: 4) {
                            Image(systemName: "clock")
                            Text(oferta.tiempoRestanteTexto)
                        }
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(red: 0.9, green: 0.8, blue: 0.6))
                        .foregroundColor(.black)
                        .cornerRadius(8)
                        .padding(12)
                    }
                    .padding(.horizontal, 20)

                    VStack(alignment: .leading, spacing: 8) {
                        Text(oferta.titulo)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        HStack {
                            Image(systemName: "storefront")
                                .foregroundColor(.gray)
                            Text("\(oferta.negocio) • \(oferta.municipio)")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }

                        HStack(alignment: .bottom, spacing: 10) {
                            Text("$\(String(format: "%.2f", oferta.precioDescuento))")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.green)
                            
                            Text("$\(String(format: "%.2f", oferta.precioOriginal))")
                                .font(.title3)
                                .strikethrough()
                                .foregroundColor(.gray)
                                .padding(.bottom, 4)
                            
                            Text("c/u")
                                .font(.caption)
                                .foregroundColor(.gray)
                                .padding(.bottom, 6)
                        }
                        .padding(.top, 5)
                    }
                    .padding(.horizontal, 20)

                    // Selector de cantidad a rescatar según inventario disponible
                    if oferta.cantidadDisponible > 0 {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Cantidad a rescatar")
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                    Text("Disponibles: \(oferta.cantidadDisponible) unidades")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Stepper("\(cantidadARescatar)", value: $cantidadARescatar, in: 1...oferta.cantidadDisponible)
                                    .labelsHidden()
                                
                                Text("\(cantidadARescatar)")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.green)
                                    .frame(minWidth: 28, alignment: .trailing)
                            }
                            .padding()
                            .background(Color(red: 0.08, green: 0.08, blue: 0.08))
                            .cornerRadius(12)
                        }
                        .padding(.horizontal, 20)
                    }

                    HStack {
                        Image(systemName: "leaf.arrow.triangle.circlepath")
                            .foregroundColor(.green)
                        Text("Este rescate evita \(String(format: "%.1f", co2Total)) kg de CO₂e")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.green)
                    }
                    .padding(.horizontal, 15)
                    .padding(.vertical, 10)
                    .background(Color.green.opacity(0.15))
                    .cornerRadius(8)
                    .padding(.horizontal, 20)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Descripción")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text("Excedente fresco del día listo para retiro inmediato en \(oferta.municipio). Al rescatarlo reduces emisiones de metano y apoyas al comercio local.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .lineSpacing(4)
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer(minLength: 150)
                }
            }

            VStack(spacing: 10) {
                Spacer()
                
                Button(action: { abrirWhatsApp() }) {
                    HStack {
                        Image(systemName: "message.fill")
                        Text("Consultar por WhatsApp")
                    }
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.green)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(Color(red: 0.06, green: 0.14, blue: 0.08))
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.green.opacity(0.5), lineWidth: 1))
                }
                
                Button(action: { pedirConfirmacion = true }) {
                    HStack {
                        Image(systemName: "bolt.fill")
                        Text(oferta.cantidadDisponible > 0
                             ? "Confirmar Rescate (\(cantidadARescatar)) • $\(String(format: "%.2f", precioTotal))"
                             : "Agotado")
                    }
                    .font(.headline)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(oferta.cantidadDisponible > 0 ? Color.green : Color.gray)
                    .cornerRadius(10)
                }
                .disabled(oferta.cantidadDisponible <= 0)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
            .background(
                LinearGradient(colors: [.clear, .black.opacity(0.95), .black], startPoint: .top, endPoint: .bottom)
                    .frame(height: 165)
                    .allowsHitTesting(false),
                alignment: .bottom
            )
        }
        .alert("¿Confirmar este rescate?", isPresented: $pedirConfirmacion) {
            Button("Sí, confirmar rescate") {
                ejecutarRescate()
            }
            Button("Cancelar", role: .cancel) { }
        } message: {
            Text("Se descontarán \(cantidadARescatar) unidad(es) de '\(oferta.titulo)' por un total de $\(String(format: "%.2f", precioTotal)) y se registrará en tu historial de Perfil.")
        }
        .alert("¡Rescate Guardado!", isPresented: $rescateExitoso) {
            Button("Aceptar") {
                dismiss()
            }
        } message: {
            Text("Has evitado \(String(format: "%.1f", co2Total)) kg de CO₂e. Puedes ver el detalle en la pestaña Perfil.")
        }
        .navigationBarHidden(true)
        .preferredColorScheme(.dark)
    }
    
    func ejecutarRescate() {
        guard oferta.cantidadDisponible >= cantidadARescatar else { return }
        
        oferta.cantidadDisponible -= cantidadARescatar
        if oferta.cantidadDisponible == 0 {
            oferta.disponible = false
        }
        
        if let usuario = usuarioActual {
            usuario.rescatesRealizados += cantidadARescatar
            usuario.co2Ahorrado += co2Total
            let tituloConCantidad = cantidadARescatar > 1 ? "\(cantidadARescatar)x \(oferta.titulo)" : oferta.titulo
            let registro = "\(tituloConCantidad)|\(oferta.negocio)|$\(String(format: "%.2f", precioTotal))|\(String(format: "%.1f", co2Total)) kg CO₂"
            usuario.historialRescates.insert(registro, at: 0)
        }
        
        try? contexto.save()
        rescateExitoso = true
    }
    
    func abrirWhatsApp() {
        let telefonoLimpio = oferta.contactoTelefono.filter { $0.isNumber }
        let numeroConCodigo = telefonoLimpio.hasPrefix("503") ? telefonoLimpio : "503\(telefonoLimpio)"
        let mensaje = "¡Hola! Vengo de EcoMercadito SV ♻️. Me interesa rescatar \(cantidadARescatar) unidad(es) de '\(oferta.titulo)' por $\(String(format: "%.2f", precioTotal)). ¿Aún está disponible?"
        
        if let mensajeCodificado = mensaje.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let url = URL(string: "https://wa.me/\(numeroConCodigo)?text=\(mensajeCodificado)") {
            UIApplication.shared.open(url)
        }
    }
}
