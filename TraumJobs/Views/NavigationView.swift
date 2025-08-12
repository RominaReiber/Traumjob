//
//  NavigationView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct NavigationView: View {
    
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Home", systemImage: "house", value: 0) {
                HomeScreen()
            }
            Tab("Favoriten", systemImage: "star", value: 1) {
                Favoriten(jobs: .constant([]), job: Job(title: "Appentwickler", details: "Entwickle Apps für die Zukunft.", salary: 60000), showNewJob: .constant(true))
            }
            Tab("Jobs", systemImage: "graduationcap.fill", value: 2) {
                JobsView()
            }
            Tab("Settings", systemImage: "gearshape", value: 3) {
                Settings()
            }
        }
    }
}

#Preview {
    NavigationView()
}
