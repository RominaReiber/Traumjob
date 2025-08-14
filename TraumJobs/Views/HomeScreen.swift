//
//  HomeScreen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI


struct HomeScreen: View {
    @AppStorage(AsKeys.username.rawValue) private var username: String = ""
    @State private var isEditing = false
    @State private var tempUsername: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                if isEditing || username.isEmpty {
                    TextField("Gib deinen Usernamen ein:", text: $tempUsername)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                    
                    Button("Speichern") {
                        username = tempUsername.trimmingCharacters(in: .whitespacesAndNewlines)
                        isEditing = false
                    }
                    .disabled(tempUsername.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    
                } else {
                    Text("Hallo \(username)")
                    
//                    Button("Bearbeiten") {
//                        tempUsername = username
//                        isEditing = true
//                    }
                }
                
                Spacer()
            }
            .navigationTitle("Home")
            .onAppear {
                tempUsername = username
            }
        }
    }
}

#Preview {
    HomeScreen()
}
