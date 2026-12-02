//
//  OfertaCardView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 16/10/26.
//

import SwiftUI

struct OfertaCardView: View {
    var titulo: String
    var comercio: String
    var precio: String
    var co2: String
    var icono: String = "takeoutbox.fill"
    var estaActiva: Bool = true
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.13, green: 0.13, blue: 0.13))
                    .frame(width: 72, height: 72)
                
                Image(systemName: icono)
                    .foregroundColor(estaActiva ? .green : .gray)
                    .font(.system(size: 28))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(titulo)
                    .font(.headline)
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                Text(comercio)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(1)
                
                HStack {
                    Text(precio)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                    
                    Spacer()
                    
                    Text(co2)
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(estaActiva ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
                        .foregroundColor(estaActiva ? .green : .red)
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color(red: 0.08, green: 0.08, blue: 0.08))
        .cornerRadius(15)
    }
}
