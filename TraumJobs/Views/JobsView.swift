//
//  JobsView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI

struct JobsView: View {
    
    @Binding var jobs: [Job]
    @State var job: Job = Job(title: "Developer", details: "Traumhafte Apps entwickeln", salary: 60000)
    @State var showNewJob: Bool = false
    
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach($jobs) { job in
                        JobAddView(jobs: jobs)
                    }
                    }
                }
            }
            .navigationTitle("Jobs")
    }
}

#Preview {
    JobsView(jobs: .constant([]))
}
