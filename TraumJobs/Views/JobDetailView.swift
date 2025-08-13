//
//  JobDetailView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 13.08.25.
//

import SwiftUI


struct JobDetailView: View {
    
    let job: Job
    @State var isFavorit: Bool = false
    
    var body: some View {
        HStack {
            VStack {
                Text(job.title)
                Text(job.details)
                Text("\(String(job.salary))€")
            }
            Spacer()
            Button {
                isFavorit.toggle()
            } label: {
                Image(systemName: job.isFavorite ? "star.slash.fill" : "star.fill")
            }.tint(job.isFavorite ? .yellow : .clear)
        }
    }
}

#Preview {
    JobDetailView(job: Job(title: "Developer", details: "Entwickle Apps", salary: 60000))
}
