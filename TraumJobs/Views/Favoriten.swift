//
//  Favoriten.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI
import SwiftData

struct Favoriten: View {
    
    @Environment(\.modelContext) private var context
    
    @Query(filter: #Predicate<Job> { $0.isFavorite == true }, sort: \Job.title, order: .reverse)
        private var favoriteJobs: [Job]
    
       
        var body: some View {
            NavigationStack {
                List {
                    ForEach(favoriteJobs) { job in
                        JobDetailView(job: job)
                    }
                }
                .navigationTitle("Favoriten")
            }
        }
    }

#Preview {
    Favoriten()
}
