//
//  cardImage.swift
//  Networkmanger
//
//  Created by Nxtwave on 11/08/25.
//

import SwiftUI

struct cardImage: View {
    let recipe: Recipe
    var body: some View {
        HStack{
            AppetizerRemoteImage(urlString: recipe.image)
                .frame(width: 60, height: 60)
                .clipped()
                .cornerRadius(8)
            VStack(alignment: .leading){
                Text(recipe.name)
                Text("$\(recipe.caloriesPerServing)")
            }
            .padding()
            
        }
    }
}

#Preview {
    cardImage(recipe: Recipe(
        id: 1,
        name: "Classic Margherita Pizza",
        ingredients: [
            "Pizza dough",
            "Tomato sauce",
            "Fresh mozzarella cheese",
            "Fresh basil leaves",
            "Olive oil",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Preheat the oven to 475°F (245°C).",
            "Roll out the pizza dough and spread tomato sauce evenly.",
            "Top with slices of fresh mozzarella and fresh basil leaves.",
            "Drizzle with olive oil and season with salt and pepper.",
            "Bake in the preheated oven for 12-15 minutes or until the crust is golden brown.",
            "Slice and serve hot."
        ],
        prepTimeMinutes: 20,
        cookTimeMinutes: 15,
        servings: 4,
        difficulty: .easy,
        cuisine: "Italian",
        caloriesPerServing: 300,
        tags: ["Pizza", "Italian"],
        userID: 166,
        image: "https://cdn.dummyjson.com/recipe-images/1.webp",
        rating: 4.6,
        reviewCount: 98,
        mealType: ["Dinner"]
    ))
}
