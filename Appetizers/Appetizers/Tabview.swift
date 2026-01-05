//
//  Tabview.swift
//  Networkmanger
//
//  Created by Nxtwave on 11/08/25.
//

import SwiftUI

struct Tabview: View {
    @EnvironmentObject var order: Order

    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
            Account()
                .tabItem {
                    Image(systemName: "person.circle")
                    Text("Account")
                    
                    
                }
            Orderview(recipe: order.orders)
                .tabItem {
                    Image(systemName: "cart")
                    Text("Orders")
                }
                .badge(order.orders.count)
        }
        
    }
}
