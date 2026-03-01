//
//  CustomARView.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 16/07/25.
//

import RealityKit
import ARKit
import FocusEntity
import SwiftUI
import Combine

class CustomARView: ARView {
    
    var focusEntity: FocusEntity?
    var sessionSettings: SessionSettings
    
    private var peopleOcclusionCancellable: AnyCancellable?
    private var objectOcclusionCancellable: AnyCancellable?
    private var lidarDebugCancellable: AnyCancellable?
    private var multiuserCancellable: AnyCancellable?
    
    required init(frame frameRect: CGRect, sessionSettings: SessionSettings){
        self.sessionSettings = sessionSettings
        
        super.init(frame: frameRect)
        
        focusEntity = FocusEntity(on: self, focus: .plane)//
        
        configure()
        
        self.initializeSettings()
        
        self.setupSubscribers()
    }
    
    required init(frame frameRect: CGRect) {
        fatalError( "init(frame:) has not been implemented")
    }
    
    @MainActor @preconcurrency required dynamic init?(coder decoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        let config = ARWorldTrackingConfiguration()
        config.planeDetection = [.horizontal, .vertical]
        
        //Configura a malha de pontos
        //Um scanner LiDAR (Light Detection and Ranging) é um sensor remoto ativo que usa lasers para medir distâncias e criar mapas 3D detalhados de objetos e ambientes. É uma tecnologia que emite pulsos de luz laser e mede o tempo que leva para esses pulsos retornarem, permitindo calcular distâncias com alta precisão.
        
        //IPHONE 16 base n tem suporte a esses scanner

        if ARWorldTrackingConfiguration.supportsSceneReconstruction(.mesh) {
            config.sceneReconstruction = .mesh //
            print("Scene reconstruction with mesh is supported and enabled.")
        } else {
            print("Scene reconstruction with mesh is NOT supported on this device.")
        }

        
        session.run(config)
    }
    
    private func initializeSettings() {
        self.updatePeopleOcclusion(isEnabled: sessionSettings.isPeopleOcclusionEnabled)
        self.updateMultiuser(isEnabled: sessionSettings.isMultiuserEnabled)
        self.updateLidarDebug(isEnabled: sessionSettings.isLidarDebugEnabled)
        self.updateObjectOcclusion(isEnabled: sessionSettings.isObjectOcclusionEnabled)
    }
    
    private func setupSubscribers() {
        
        // 1. Assina as mudanças na propriedade 'isPeopleOcclusionEnabled' do 'sessionSettings'.
        //    Sempre que 'isPeopleOcclusionEnabled' muda de valor, o bloco de código abaixo é executado.
        self.peopleOcclusionCancellable = sessionSettings.$isPeopleOcclusionEnabled.sink { [weak self] isEnabled in
            self?.updatePeopleOcclusion(isEnabled: isEnabled)
        }
        
        self.objectOcclusionCancellable = sessionSettings.$isObjectOcclusionEnabled.sink { [weak self] isEnabled in
            self?.updateObjectOcclusion(isEnabled: isEnabled)
        }
        
        self.lidarDebugCancellable = sessionSettings.$isLidarDebugEnabled.sink { [weak self] isEnabled in
            self?.updateLidarDebug(isEnabled: isEnabled)
        }
        
        self.multiuserCancellable = sessionSettings.$isMultiuserEnabled.sink { [weak self] isEnabled in
            self?.updateMultiuser(isEnabled: isEnabled)
        }
    }
    
    private func updatePeopleOcclusion(isEnabled: Bool){
        print("\(#file): isPeopleOcclusionEnabled is now: \(isEnabled) ")
        
        guard ARWorldTrackingConfiguration.supportsFrameSemantics(.personSegmentationWithDepth) else {
            print("Dispositivo não suporta Person Segmentation with Depth.")
            return
        }
        
        guard let configuration = self.session.configuration as? ARWorldTrackingConfiguration else {
            print("Configuração da sessão AR não é ARWorldTrackingConfiguration.")
            return
        }
 
        if isEnabled {
            configuration.frameSemantics.insert(.personSegmentationWithDepth)
        } else {
            configuration.frameSemantics.remove(.personSegmentationWithDepth)
        }
        
        self.session.run(configuration)
    }
    
    private func updateObjectOcclusion(isEnabled: Bool){
        print("\(#file): isObjectOcclusionEnabled is now: \(isEnabled) ")
        
        if isEnabled {
            self.environment.sceneUnderstanding.options.insert(.occlusion)
        } else {
            self.environment.sceneUnderstanding.options.remove(.occlusion)
        }
        
    }
    
    private func updateLidarDebug(isEnabled: Bool){
        print("\(#file): isLidarDebugEnabled is now: \(isEnabled) ")
        
        if isEnabled {
            self.debugOptions.insert(.showFeaturePoints) // Ou .showSceneUnderstanding, .showWorldOrigin etc.
        } else {
            self.debugOptions.remove(.showFeaturePoints)
        }
    }
    
    private func updateMultiuser(isEnabled: Bool){
        print("\(#file): is isMultiuserEnabled is now: \(isEnabled) ")
    }
    
}
