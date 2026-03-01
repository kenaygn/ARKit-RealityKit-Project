//
//  PlacementView.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 16/07/25.
//

import SwiftUI

struct PlacementView: View {
    @EnvironmentObject var placementSettings: PlacementSettings
    
    var body: some View {
        HStack {
            
            Spacer()
            
            PlacementBotton(systemIconName: "xmark.circle.fill", action: {
                print("Botao de cancelar pressionado")
                self.placementSettings.selectedModel = nil
            })
                    
            
            Spacer()
                        
            PlacementBotton(systemIconName: "checkmark.circle.fill", action: {
                print("Botao de confirmar pressionado")
                
                self.placementSettings.confirmedModel = self.placementSettings.selectedModel
                self.placementSettings.selectedModel = nil
            })
            
            Spacer()
            
            
        }
        .padding(.bottom, 30)
        
    }
}


struct PlacementBotton: View {
    let systemIconName: String
    let action: () -> Void
    
    var body: some View {
        
        Button(action: {
            self.action()
        }){
            Image(systemName: self.systemIconName)
                .font(.system(size: 50, weight: .light, design: .default))
                .foregroundColor(.white)
                .buttonStyle(PlainButtonStyle())
        }
        .frame(width: 75, height: 75)
        
        
    }
}
