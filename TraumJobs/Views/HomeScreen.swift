//
//  HomeScreen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct HomeScreen: View {
    
    @AppStorage(AsKeys.username.rawValue) var username: String = "Username"
    
    var body: some View {
        VStack {
            Text("Hallo \(username)")
            TextField("Gib deinen Usernamen ein:", text: $username)
        }
    }
}

#Preview {
    HomeScreen()
}
