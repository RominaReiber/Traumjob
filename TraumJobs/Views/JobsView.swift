//
//  JobsView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI
import SwiftData

struct JobsView: View {
    
    @Query private var newJobs: [Job]
    @Query(sort: \Job.title, order: .reverse) private var sortedJobs: [Job]
    
    @State var showNewJob: Bool = false
    
    var body: some View {
        NavigationStack {
                VStack {
                    List {
                        ForEach(newJobs) { job in
                            JobDetailView(job: job)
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
}

#Preview {
    JobsView()
}
