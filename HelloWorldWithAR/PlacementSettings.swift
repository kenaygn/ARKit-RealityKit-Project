//
//  PlacementSetting.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 16/07/25.
//

import SwiftUI
import RealityKit
import Combine

class PlacementSettings: ObservableObject {
    //Quando selecionar a model no BrowserView, essa variavel vai mudar
    @Published var selectedModel: Model?
    
    //Quando confirmar o posicionamente da model
    @Published var confirmedModel: Model? {
        //O willSer é executado imediatamente antes que o novo valor (newValue) seja armazenado na propriedade confirmedModel.
        willSet(newValue) {
            guard let model = newValue else {
                print ("confirmedModel is nil")
                return
            }
            
            print("confirmedModel to \(model.name)")
            
            //Apos ser corfirmar adiciona a model confirmada para a matriz
            self.recentlyPlaced.append(model)
        }
    }
    
    //Essa variavel vai guardar as model selecionadas recentiment. O ultimo Elemento do Array é o elemento mais recente
    @Published var recentlyPlaced: [Model] = []
    
    //Essa propriedade tem o objeto cancelavel para a SceneEvents
    var sceneObeserver: Cancellable?
}
