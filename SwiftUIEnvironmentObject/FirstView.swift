//
//  ContentView.swift
//  SwiftUIEnvironmentObject
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct FirstView: View {
    @ObservedObject var user : User = User()
    @ObservedObject var account : Account = Account()
    
    var body: some View {
        NavigationStack{
            VStack(alignment : .leading){
                Text("User name is \(user.name)")
                Text("Balance is \(account.balance)")
                NavigationLink {
                    SecondView()
                } label: {
                    Text("Second View")
                }
                Spacer()
            }.padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .navigationTitle("Environment Object")
        }.environmentObject(user)
            .environmentObject(account)
        
    }
}

#Preview {
    FirstView()
}


