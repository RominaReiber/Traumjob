//
//  NavigationView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct NavigationBarView: View {
    
    @State private var selectedTab = 0
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomeScreen()
            }
            Tab("Favoriten", systemImage: "star") {
                Favoriten()
            }
            Tab("Jobs", systemImage: "graduationcap.fill") {
                JobsView()
            }
            Tab("Settings", systemImage: "gearshape") {
               Settings()
            }
            Tab("Skills", systemImage: "sparkles") {
               SkillsView()
            }
        }
    }
}


#Preview {
    NavigationBarView()
        .modelContainer(for: [Job.self], inMemory: true)
}
