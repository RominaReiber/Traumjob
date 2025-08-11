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
            Tab("Settings", systemImage: "gearshape", value: 1) {
                Settings()
            }
        }
    }
}

#Preview {
    NavigationView()
}
