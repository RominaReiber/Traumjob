//
//  HomeScreen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct HomeScreen: View {
    
    @AppStorage(AsKeys.username.rawValue) var username: String = "Username"
    @Binding var showNewJob: Bool
    @Query private var newJobs: [Job]
    
    var body: some View {
        VStack {
            NavigationStack {
                Text("Hallo \(username)")
                TextField("Gib deinen Usernamen ein:", text: $username)
                Spacer()
                Button {
                    showNewJob.toggle()
                } label: {
                    Text("Hinzufügen")
                        .padding()
                        .padding(.horizontal, 8)
                        .frame(maxWidth: .infinity)
                        .background(Color.green.opacity(0.8))
                        .foregroundColor(.black)
                        .cornerRadius(10)
                }
                .padding()
                .sheet(isPresented: $showNewJob) {
                    JobAddView(showNewJob: true)
                }
                .navigationTitle("Home")
            }
        }
    }
}

#Preview {
    HomeScreen(showNewJob: .constant(false))
}
