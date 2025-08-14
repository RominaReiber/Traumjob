//
//  JobAddView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI

struct JobAddView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State var jobTitel: String = ""
    @State var jobDetails: String = ""
    @State var jobSalary: Int = 0
    @State var newJobSalary: String = ""
    
    @Binding var showNewJob: Bool
    @State var jobs = joblist

    
    var body: some View {
        VStack {
            Form {
                TextField("Job Titel", text: $jobTitel)
                TextField("Job Beschreibung", text: $jobDetails)
                TextField("Gehalt", text: $newJobSalary )
                Button("Job hinzufügen") {
                    guard !jobTitel.isEmpty, !jobDetails.isEmpty, let salaryInt = Int(newJobSalary) else {
                        return
                    }
                    let newJob = Job(title: jobTitel, details: jobDetails, salary: salaryInt)
                    
                    context.insert(newJob)
                    print(newJob.title)
                    dismiss()

                }
                Button("Abbrechen", role: .cancel) {showNewJob.toggle()}
                    .foregroundStyle(Color.red)
                
            }
            
        }
    }
}


#Preview {
    JobAddView(showNewJob: .constant(true))
        .modelContainer(for: Job.self, inMemory: true)
}
