//
//  JobDetailView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 13.08.25.
//

import SwiftUI
import SwiftData


struct JobDetailView: View {
    
    @Environment(\.modelContext) private var context
    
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
                job.isFavorite.toggle()
            } label: {
                Image(systemName: job.isFavorite ? "star.fill" : "star")
            }.tint(job.isFavorite ? .yellow : .yellow)
        }
    }
}

#Preview {
    JobDetailView(job: Job(title: "Developer", details: "Entwickle Apps", salary: 60000))
}
