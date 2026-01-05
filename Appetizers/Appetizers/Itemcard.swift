//
//  Itemcard.swift
//  Networkmanger
//
//  Created by Nxtwave on 11/08/25.
//

import SwiftUI

struct Itemcard: View {
    let recipe: Recipe
    @EnvironmentObject var order:Order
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
            Spacer()
            Button {
                if let index = order.orders.firstIndex(of: recipe) {
                    order.removeOrder(at: index)
                }
            } label: {
                Image(systemName: "trash.fill")
                    .foregroundStyle(Color.red)
                    .padding()
            }
                .padding()
                 Spacer()
        }
    }
}

