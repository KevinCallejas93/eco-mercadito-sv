//
//  SplashScreenView.swift
//  EcoMercadito
//
//  Created by Kevin Callejas on 15/10/26.
//

import SwiftUI

struct SplashScreenView: View {
    @Binding var mostrarSplash: Bool
    
    var body: some View {
        ZStack {
            
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 16) {
                Spacer()
                
                Image(systemName: "leaf.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 85, height: 85)
                    .foregroundColor(.green)
                
                Text("EcoMercadito SV")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Verificando sesión local sin red...")
                    .font(.caption2)
                    .foregroundColor(.gray)
                
                Spacer()
                
                Text("ECOMERCADITO • GREEN iOS")
                    .font(.caption2)
                    .tracking(3)
                    .foregroundColor(.gray)
                    .padding(.bottom, 30)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeOut(duration: 0.3)) {
                    mostrarSplash = false
                }
            }
        }
    }
}
