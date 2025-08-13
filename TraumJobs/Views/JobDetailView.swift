//
//  JobDetailView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 13.08.25.
//

import SwiftUI


struct JobDetailView: View {
    
    let job: Job
    
    var body: some View {
        VStack {
            Text(job.title)
            Text(job.details)
            Text("\(String(job.salary))")
        }
    }
}

#Preview {
    JobDetailView(job: Job(title: "Developer", details: "Entwickle Apps", salary: 60000))
}
