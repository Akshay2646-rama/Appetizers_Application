//
//  ContentView.swift
//  Networkmanger
//
//  Created by Nxtwave on 07/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var recipes: [Recipe] = []
    @State private var errorMessage: String? = nil
    @State private var selectedrecipe : Recipe? = nil
    var body: some View {
       
            NavigationStack {
                List(recipes, id: \.id) { recipe in
                    cardImage(recipe: recipe)
                        .onTapGesture {
                            selectedrecipe = recipe
                        }
                }
                .scrollIndicators(.hidden)
                .fullScreenCover(item: $selectedrecipe) { selectedRecipe in
                    foodHolder(recipe: selectedRecipe)
                        .navigationBarBackButtonHidden()
                }
                .navigationTitle("Appetizers")
            }
            
            .task {
                do {
                    recipes = try await NetworkManager.shared.getAppetizers()
                } catch {
                    errorMessage = error.localizedDescription
                }
            }
        
    }
}

#Preview {
    ContentView()
}
