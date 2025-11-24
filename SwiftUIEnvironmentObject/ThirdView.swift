//
//  ThirdView.swift
//  SwiftUIEnvironmentObject
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct ThirdView: View {
    @EnvironmentObject var user : User
    @EnvironmentObject var accout : Account
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading){
                Text("User name is \(user.name)")
                Text("Balance name is \(accout.balance)")
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .navigationTitle("Third View")
        }
        
    }
}

#Preview {
    ThirdView()
        .environmentObject(User())
        .environmentObject(Account())
}
