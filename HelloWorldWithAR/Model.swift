//
//  Model.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 16/07/25.
//

import SwiftUI
import RealityKit
import Combine

//Este Enum permite que eu rode um forEach e consiga pegar todas as categorias com o ModelCategory.allCases
enum ModelCategory: CaseIterable {
    case animals
    case sports
    case objects
//    case space
    
    var label: String {
        get{
            switch self {
            case .animals:
                return "Animais"
//            case .space:
//                return "Espaço"
            case .sports:
                return "Esportes"
            case .objects:
                return "Objetos"
            }
        }
    }
}

class Model {
    var name: String
    var category: ModelCategory
    var thumbnail: UIImage
    var modelEntity: ModelEntity?
    var scaleComposation: Float
    
    private var cancellables: AnyCancellable?
    
    
    init (name: String, category: ModelCategory, scaleComposation: Float = 1.0){
        self.name = name
        self.category = category
        self.thumbnail = UIImage(named: name) ?? UIImage(systemName: "photo")!
        self.scaleComposation = scaleComposation
    }
    
    //Criar metodo assincrono de carregar as ModelEntity
    func loadModelEntity(filename: String) async {
        let filename = self.name
        
        do {
            // Nova API para carregar ModelEntity
            // 'in: nil' significa o bundle principal da aplicação
            // 'resource: nil' significa que não há nenhum ResourceBase customizado
            let newModelEntity = try await ModelEntity(named: filename, in: nil)
            
            // Atribuir o modelo carregado
            self.modelEntity = newModelEntity
            print("Modelo \(filename) carregado com sucesso!")
            
            // Se precisar arrumar a escala
           
            
        } catch {
            print("Falha ao carregar o modelo \(filename): \(error)")
        }
    }
}

struct Models {
    var all: [Model] = []
    
    init (){
        //animals
        let hummingbird = Model(name: "hummingbird", category: .animals)
        let seahorse = Model(name: "seahorse", category: .animals)
        let chameleon = Model(name: "chameleon", category: .animals)
            
        self.all += [hummingbird, seahorse, chameleon]
        
        //Sports
        let baseballGlove = Model(name: "baseball-glove", category: .sports)
        let boxingGlove = Model(name: "boxing-glove", category: .sports)
        let baseball = Model(name: "baseball", category: .sports)
        let basketball = Model(name: "basketball", category: .sports)
        let football = Model(name: "football", category: .sports)
        let soccerball = Model(name: "soccerball", category: .sports)
        
        self.all += [baseballGlove, boxingGlove, baseball, basketball, football, soccerball]
        
        //Objects
        let biplane = Model(name: "biplane", category: .objects)
        let drummertoy = Model(name: "drummertoy", category: .objects)
        let pancakes = Model(name: "pancakes", category: .objects)
        let stratocaster = Model(name: "stratocaster", category: .objects)
        let toycar = Model(name: "toycar", category: .objects)
        let vintagerobot2k = Model(name: "vintagerobot2k", category: .objects)
        
        self.all += [biplane, drummertoy, pancakes, stratocaster, toycar, vintagerobot2k]
        
        //Space
//        let rover = Model(name: "rover", category: .space)
//        let hab = Model(name: "hab", category: .space)
//        let cosmonaut = Model(name: "cosmonaut", category: .space)
//        
//        self.all += [rover, hab, cosmonaut]
        
    }
    
    func get( category: ModelCategory ) -> [Model]? {
        return all.filter { $0.category == category }
    }
}
