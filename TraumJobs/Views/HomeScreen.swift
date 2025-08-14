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
        NavigationStack {
            VStack {
                    Text("Hallo \(username)")
                    
                    if !valideUsername {
                        TextField("Gib deinen Usernamen ein:", text: $username)
                            .textFieldStyle(.roundedBorder)
                            .padding()
                    }
                    
                    Spacer()
                    
                    }
                    .navigationTitle("Home")
                    .onAppear {
                        valideUsername = username != "Username"
                    }
                    .onChange(of: username) { oldValue, newValue in
                        valideUsername = newValue != "Username"
                    }
                    
                }
            }
        }
    


#Preview {
    HomeScreen()
}
