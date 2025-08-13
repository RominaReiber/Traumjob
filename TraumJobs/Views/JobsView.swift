//
//  JobsView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI
import SwiftData

struct JobsView: View {
    
    @Binding var jobs: [Job]
    @State var job: Job = Job(title: "Developer", details: "Traumhafte Apps entwickeln", salary: 60000)
    @Query private var newJobs: [Job]
    @State var showNewJob: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(jobs) { job in
                        JobDetailView(job: job)
                    }
                    }
                }
            Button {
                showNewJob.toggle()
            } label: {
                Text("Hinzufügen")
                    .padding()
                    .padding(.horizontal, 8)
                    .frame(maxWidth: .infinity)
                    .background(Color.green.opacity(0.8))
                    .foregroundColor(.black)
                    .cornerRadius(10)
            }
            .padding()
            .sheet(isPresented: $showNewJob) {
                JobAddView(showNewJob: $showNewJob)
            }
            }
            .navigationTitle("Jobs")
    }
}

#Preview {
    JobsView(jobs: .constant([]))
}
