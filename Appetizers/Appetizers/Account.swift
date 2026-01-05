//
//  Account.swift
//  Networkmanger
//
//  Created by Nxtwave on 11/08/25.
//

import SwiftUI

struct Account: View {
    @State var extranap: Bool = false
    @State var extraDrinks: Bool = false
    var body: some View {
        VStack{
        Text("Account")
            .font(.system(size: 30, weight: .bold, design: .default))
        Text("personal Info")
            .foregroundStyle(Color.gray)
            .font(.system(size: 18, weight: .bold, design: .default))
            Form{
                Section{
                    TextField("First Name",text: .constant(""))
                    TextField("Last Name",text: .constant(""))
                    TextField("Email",text: .constant(""))
                    DatePicker("Birthday", selection: .constant(Date()), displayedComponents: .date)
                    Button {
                        
                    } label: {
                        Text("Save Changes")
                            .foregroundStyle(Color.green)
                    }
                    Text("Requests")
                    Toggle("Extra Napkins", isOn: $extranap)
                    Toggle("Frequent Refills", isOn: $extraDrinks)
                    
                }
            }
        }
    }
}

#Preview {
    Account()
}
