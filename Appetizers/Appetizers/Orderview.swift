//
//  Orderview.swift
//  Networkmanger
//
//  Created by Nxtwave on 11/08/25.
//

import SwiftUI
import Combine



struct Orderview: View {
    let recipe: [Recipe]
    @State var goBack : Bool = false
    @EnvironmentObject var order: Order
    var body: some View {
        NavigationStack{
                VStack{
                    HStack {
                        Spacer()
                        Button {
                            goBack = true
                        } label: {
                            Image(systemName: "xmark")
                        }
                    }
                    .padding(.horizontal)
                    HStack{
                        Text("Order")
                            .font(.system(size: 35, weight: .bold))
                            .padding()
                        
                        Spacer()
                    }
                    
                    ForEach(recipe,id:\.id){recipe in
                        Itemcard(recipe: recipe)
                    }
                    .scrollIndicators(.hidden)
                    .padding()
                Spacer()
                    Button {
                        
                    } label: {
                        Text("\(String(format: "%.2f", order.totalPrice)) - Place Order")
                            .font(.system(size: 20, weight: .bold))
                            .frame(width:200, height: 20)
                            .foregroundStyle(Color.green)
                            .padding()
                           
                    }
            }
        }
    }
}


#Preview {
    Orderview(recipe: [])
}

