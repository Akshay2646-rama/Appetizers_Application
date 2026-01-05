//
//  foodHolder.swift
//  Networkmanger
//
//  Created by Nxtwave on 08/08/25.
//

import SwiftUI

struct foodHolder: View {
    @Environment(\.dismiss) var dismiss
        @State var showImagePicker = false
        @EnvironmentObject var order: Order
        let recipe: Recipe
        var body: some View {
            NavigationStack{
                ZStack{
                    Color.gray.opacity(0.3)
                        .ignoresSafeArea()
                    
                    VStack{
                        
                        HStack{
                            Spacer()
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "xmark")
                                    .foregroundStyle(.black)
                            }
                            .padding()
                        }
                        
//                        AsyncImage(url: URL(string: recipe.image)!)
//
//                            .scaledToFit()
//                            .frame(width: 350, height: 350)
//                            .cornerRadius(20)
//                        
                        AppetizerRemoteImage(urlString: recipe.image)
                            .frame(width:150, height: 100)
                        
                        Text(recipe.name)
                            .font(.system(size: 25, weight: .semibold))
                        
                        Text(recipe.instructions.joined(separator: "\n"))
                            .font(.system(size: 18,weight: .medium))
                            .padding()
                        
                        Text("Cook Time: \(recipe.cookTimeMinutes) minutes")
                            .font(.system(size: 15, weight: .semibold))
                        
                        Text("Calories: \(recipe.caloriesPerServing) per serving")
                            .font(.system(size: 15, weight: .semibold))
                        
                        Button {
                            order.addOrder(appetizer: recipe)
                            dismiss()
                        } label: {
                            Text(String("$\(recipe.caloriesPerServing) -Add to order"))
                                .frame(width: 150, height: 35)
                                .background(Color.blue)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(.white)
                                .cornerRadius(10)
                                .padding(.bottom)
                            
                        }
                    }
                    .background(Color.white)
                    .padding()
                    .cornerRadius(20)
                }
                
                
    //            .navigationDestination(isPresented: $addtoorder){
    //                Orders_page(recipe: recipe)
    //                    .navigationBarBackButtonHidden()
    //            }
    //            .navigationDestination(isPresented: $goback){
    //                MainTabView(recipe: recipe)
    //                    .navigationBarBackButtonHidden()
    //            }
            }
            
        }
    }
