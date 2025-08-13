//
//  HomeScreen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct HomeScreen: View {
    
    @AppStorage(AsKeys.username.rawValue) var username: String = "Username"
    @State var showNewJob: Bool = false
    @State var valideUsername: Bool = false
  
    
    var body: some View {
        VStack {
            NavigationStack {
                Text("Hallo \(username)")
//                if username != "Username" {
//                    valideUsername.toggle()
//                }
                if !valideUsername {
                    TextField("Gib deinen Usernamen ein:", text: $username)
                }
                
                Spacer()
                
    
                .navigationTitle("Home")
            }
        }
    }
}

#Preview {
    HomeScreen()
}
