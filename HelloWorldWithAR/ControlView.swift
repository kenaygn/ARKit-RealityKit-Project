//
//  ControlView.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 15/07/25.
//

import SwiftUI

struct ControlView: View {
    @Binding var isControlsVisible: Bool
    @Binding var showBrowser: Bool
    @Binding var showSettings: Bool
    
    var body: some View {
        
        VStack {
            
            ControlVisibilityToggleButton(isControlsVisible: $isControlsVisible)
            
            Spacer()
            
            if isControlsVisible {
                ControlButtonBar(showBrowser: $showBrowser, showSettings: $showSettings)
                    
            }
            
        }
    }
}

struct ControlVisibilityToggleButton: View {
    
    @Binding var isControlsVisible: Bool
    
    var body: some View {
        HStack{
                
            Spacer()
            
            ZStack{
                Color.black.opacity(0.25)
                
                Button(action: {
                    print("Visibility toggle button pressed.")
                    withAnimation(.easeInOut){
                        self.isControlsVisible.toggle()
                    }
                    
                }){
                    Image(systemName: self.isControlsVisible ? "rectangle" : "slider.horizontal.below.rectangle")
                        .font(.system(size: 25))
                        .foregroundStyle(.white)
                        .buttonStyle(PlainButtonStyle())
                }
            }
            .frame(width: 50, height: 50)
            .cornerRadius(25)
            
        }
        .padding(.top, 44)
        .padding(.trailing, 20)
        
    }
}

struct ControlButtonBar: View {
    @Binding var showBrowser: Bool
    @Binding var showSettings: Bool
    
    var body: some View {
        
        HStack{
            
            //Botao de mostrar item recente
            MostRecentlyPlacedButton()
            
            Spacer()
            
            //Botao de Busca
            ControlButton(iconName: "square.grid.2x2", action: {
                print("Browser button pressed.")
                self.showBrowser.toggle()
                
            } ).sheet(isPresented: $showBrowser, content: {
                BrowserView(showBrowser: $showBrowser)
            })
            
            Spacer()
            
            //Botao de configurações
            ControlButton(iconName: "slider.horizontal.3", action: {
                print("Settings button pressed.")
                self.showSettings.toggle()
            } ).sheet(isPresented: $showSettings){
                SettingsView(showSettings: $showSettings)
            }
            
        }
        .frame(maxWidth: .infinity)
        .padding(30)
        .background(Color.black.opacity(0.25))
        
        
        
        
    }
}

struct ControlButton: View {
    
    let iconName: String
    let action: () -> Void
    
    var body: some View {
        
        Button(action: {
            self.action()
        }){
            Image(systemName: iconName)
                .foregroundColor(.white)
                .font(.system(size: 35))
                .buttonStyle(PlainButtonStyle())
        }
        .frame(width: 50, height: 50)
        
    }
}

struct MostRecentlyPlacedButton: View {
    @EnvironmentObject var placementSettings: PlacementSettings
    
    var body: some View {
        
        Button(action: {
            print("Most Recently Placed Button pressed")
            self.placementSettings.selectedModel = self.placementSettings.recentlyPlaced.last
        }){
            if let mostRecentlyPlacedModel = self.placementSettings.recentlyPlaced.last {
                Image(uiImage: mostRecentlyPlacedModel.thumbnail)
                    .resizable()
                    .frame(width: 46)
                    .aspectRatio(1/1 ,contentMode: .fit)
                    .buttonStyle(PlainButtonStyle())
            } else {
                Image(systemName: "clock")
                    .font(.system(size: 35))
                    .foregroundColor(.white)
                    .buttonStyle(PlainButtonStyle())
            }
        }
        .frame(width: 50, height: 50)
        .cornerRadius(8)
    }
}
