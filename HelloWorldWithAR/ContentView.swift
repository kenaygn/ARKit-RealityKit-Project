//
//  ContentView.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 15/07/25.
//

import SwiftUI
import RealityKit

struct ContentView: View {
    @EnvironmentObject var placementSettings: PlacementSettings
    @State private var isControlsVisible: Bool = true
    @State private var showBrowser: Bool = false
    @State private var showSettings: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom){
            
            ARViewContainer()
            
            
            if placementSettings.selectedModel != nil {
                PlacementView()
            }else {
                ControlView(isControlsVisible: $isControlsVisible, showBrowser: $showBrowser, showSettings: $showSettings)
            }
            
        }
        .edgesIgnoringSafeArea(.all)
        
        
    }
}

struct ARViewContainer: UIViewRepresentable {
    @EnvironmentObject var placementSettings: PlacementSettings
    @EnvironmentObject var sessionSettings: SessionSettings
    
    
    func makeUIView(context: Context) -> CustomARView {
        
        let arView = CustomARView(frame: .zero, sessionSettings: sessionSettings)
        
        //Subscribe to SceneEvents.Update
        self.placementSettings.sceneObeserver = arView.scene.subscribe(to: SceneEvents.Update.self) { event in
            
            //Call update Scene method
            self.updateScene(for: arView)
        }
        
        return arView
    }
    
    func updateUIView(_ uiView: CustomARView, context: Context) {
        
    }
    
    private func updateScene(for arView: CustomARView) {
        
        // Apenas quando o usuario ja estiver selecionado o local que deseja por a model
        arView.focusEntity?.isEnabled = self.placementSettings.selectedModel != nil
     
        // Adicionar a model na cena se estiver o posicionamento estiver confirmado
        if let confirmedModel = placementSettings.confirmedModel, let modelEntity = confirmedModel.modelEntity {
            
            //chamar place method
            self.place(modelEntity, in: arView)
            
            self.placementSettings.confirmedModel = nil
        }
        
    }
    
    private func place(_ modelEntity: ModelEntity, in arView: CustomARView){ // Mude o tipo para CustomARView
            
            // 1. Clona a modelEntity.
            let clonedEntity = modelEntity.clone(recursive: true)
            
            // 2. Habilita gestos de translação e rotação para a entidade clonada
            clonedEntity.generateCollisionShapes(recursive: true)
            arView.installGestures([.translation, .rotation], for: clonedEntity)
            
            // --- A MUDANÇA CRUCIAL ESTÁ AQUI ---
            // Pega a transformação (posição e rotação) da âncora do FocusEntity
            // para posicionar o objeto.
            if let anchorTransform = arView.focusEntity?.anchor?.transform {
                // Cria uma AnchorEntity usando a matriz de transformação mundial do FocusEntity
                let anchorEntity = AnchorEntity(world: anchorTransform.matrix)
                anchorEntity.addChild(clonedEntity)
                arView.scene.addAnchor(anchorEntity)
                print("ModelEntity adicionada na cena no ponto de foco do FocusEntity.")
            } else {
                // Fallback: se por algum motivo o FocusEntity não tiver uma âncora válida,
                // adiciona o objeto a um plano genérico.
                let anchorEntity = AnchorEntity(plane: .any)
                anchorEntity.addChild(clonedEntity)
                arView.scene.addAnchor(anchorEntity)
                print("Nenhum ponto de foco válido do FocusEntity. ModelEntity adicionada à cena em um plano genérico.")
            }
            
            print("ModelEntity adicionada na cena.")
        }
}
    
    
    


#Preview {
    ContentView()
        .environmentObject(PlacementSettings())
        .environmentObject(SessionSettings())
}
