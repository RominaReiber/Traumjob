//
//  Favoriten.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI

struct Favoriten: View {
    
    @Binding var jobs: [Job]
    @State var job: Job
    @Binding var showNewJob: Bool
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
//                    ForEach($jobs) { job in
//                        JobsView(jobs: $jobs, job: Job, showNewJob: .constant(true))
//                    }
                    }
                }
            }
            .navigationTitle("Favoriten")
        }
    }


#Preview {
    Favoriten(jobs: .constant([]), job: Job(title: "Appentwickler", details: "Entwickle Apps für die Zukunft.", salary: 60000), showNewJob: .constant(true))
}
