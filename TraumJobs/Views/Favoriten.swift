//
//  Favoriten.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI

struct Favoriten: View {
    
    @Binding var jobs: [Job]
    @State var job: Job = Job(title: "Appentwickler", details: "Lebe deinen Traum", salary: 70000)
    @State var showNewJob: Bool = false
    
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
    Favoriten(jobs: .constant([]))
}
