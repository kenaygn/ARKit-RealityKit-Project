//
//  BrowserView.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 15/07/25.
//

import SwiftUI

struct BrowserView: View {
    @Binding var showBrowser: Bool
    
    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                //GridViews
                RecentsGrid(showBrowser: $showBrowser)
                ModelsByCategoryView(showBrowser: $showBrowser)
            }
            .navigationBarTitle(Text("Pesquisar"), displayMode: .inline)
            .navigationBarItems(trailing:
                Button(action: {
                    self.showBrowser.toggle()
                }) {
                    Text("Done")
                }
            )
        }

        
    }
}

struct RecentsGrid: View {
    @EnvironmentObject var placementSettings: PlacementSettings
    @Binding var showBrowser: Bool
    
    var body: some View {
        if !self.placementSettings.recentlyPlaced.isEmpty {
            HorizontalGrid(showBrowser: $showBrowser, title: "Recentes", items: getRecentsUniqueOrdered())
        }
    }
    
    
    func getRecentsUniqueOrdered() -> [Model] {
        var recentsUniqueOrderedArray: [Model] = []
        var modelNameSet: Set<String> = []
        
        for model in self.placementSettings.recentlyPlaced.reversed() {
            
            if !modelNameSet.contains(model.name) {
                recentsUniqueOrderedArray.append(model)
                modelNameSet.insert(model.name)
            }
            
        }
        
        return recentsUniqueOrderedArray
        
        
    }
}

struct ModelsByCategoryView: View {
    @Binding var showBrowser: Bool
    let models = Models()

    var body: some View {
        VStack{
            ForEach(ModelCategory.allCases, id: \.self){ category in
                
                if let modelsByCategory = models.get(category: category){
                    HorizontalGrid(showBrowser: $showBrowser , title: category.label, items: modelsByCategory)
                }
            }
        }
    }
    
}



struct HorizontalGrid: View {
    @EnvironmentObject var placementSettings: PlacementSettings
    @Binding var showBrowser: Bool
    var title: String
    var items: [Model]
    var gridItemsLayout = [GridItem(.fixed(150))]
    
    
    var body: some View {
        
        VStack(alignment: .leading){
            
            Text(title)
                .font(.title2).bold()
                .padding(.leading, 22)
                .padding(.top, 10)
            
            ScrollView(.horizontal, showsIndicators: false){
                LazyHGrid(rows: gridItemsLayout, spacing: 30){
                    ForEach(0..<items.count){ index in
                        
                        let model = items[index]
                        
                        ItemBotton(showBrowser: $showBrowser, model: model) {
                            //Chamada assincrona para carregar modelEntity
                            Task{
                               await model.loadModelEntity(filename: model.name)
                            }
                            
                            //Selecionar a posicionamento da model
                            self.placementSettings.selectedModel = model
                            
                            print("Pressed: \(model.name)")
                            
                        }
                    }
                }
                .padding(.horizontal, 22)
                .padding(.vertical, 10)
                
            }
        }
        
   
    }
}


struct ItemBotton: View {
    @Binding var showBrowser: Bool
    let model : Model
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            self.action()
            showBrowser = false
        }){
            Image(uiImage: model.thumbnail)
                .resizable()
                .frame(height: 150)
                .aspectRatio(1/1, contentMode: .fit)
                .background(Color(UIColor.secondarySystemFill))
                .cornerRadius(8)
        }
    }
}
