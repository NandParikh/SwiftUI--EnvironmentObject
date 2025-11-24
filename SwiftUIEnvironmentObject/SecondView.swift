//
//  SecondView.swift
//  SwiftUIEnvironmentObject
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct SecondView: View {
    @EnvironmentObject var user : User
    @EnvironmentObject var account : Account
    
    var body: some View {
        
        NavigationStack {
            VStack(alignment: .leading){
                Text("Name is \(user.name)")
                
                Stepper("Balance is \(account.balance)", value: $account.balance)
                
                NavigationLink {
                    ThirdView()
                } label: {
                    Text("Third View")
                }
                Spacer()
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .navigationTitle("Second View")
        }
        
    }
}

#Preview {
    SecondView()
        .environmentObject(User())
        .environmentObject(Account())
}
