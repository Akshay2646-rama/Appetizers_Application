//
//  AppetizersApp.swift
//  Appetizers
//
//  Created by Nxtwave on 09/08/25.
//

import SwiftUI
import Combine

@main
struct AppetizersApp: App {
    var order = Order()
    
    var body: some Scene {
        WindowGroup {
            Tabview().environmentObject(order)
               
        }
    }
}


final class Order : ObservableObject {
    
    @Published var orders : [Recipe] = []
    func addOrder(appetizer: Recipe) {
        orders.append(appetizer)
    }
    var totalPrice : Double  {
        Double(orders.reduce(0) { $0 + $1.caloriesPerServing})
    }
    func removeOrder(at index: Int) {
        orders.remove(at: index)
    }
    
}

