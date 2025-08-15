//
//  JobAddView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import SwiftUI
import SwiftData

struct JobAddView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query(sort: \Skill.title) private var allSkills: [Skill]
    
    @State private var selectedSkills: [Skill] = []
    @State var jobTitel: String = ""
    @State var jobDetails: String = ""
    @State var jobSalary: Int = 0
    @State var newJobSalary: String = ""
    
    @Binding var showNewJob: Bool
    @State var jobs = joblist

    
    var body: some View {
        VStack {
            Form {
                Section {
                    TextField("Job Titel", text: $jobTitel)
                    TextField("Job Beschreibung", text: $jobDetails)
                    TextField("Gehalt", text: $newJobSalary )
                }
                Section(header: Text("Skills")) {
                        Menu {
                          ForEach(allSkills) { skill in
                            Button {
                              if !selectedSkills.contains(skill) {
                                selectedSkills.append(skill)
                              }
                            } label: {
                              Text(skill.title)
                            }
                          }
                        } label: {
                          HStack {
                            Text("Add Skill")
                            Spacer()
                            Image(systemName: "plus.circle")
                              .foregroundColor(.blue)
                          }
                        }
                        if selectedSkills.isEmpty {
                          Text("No skills selected yet")
                            .foregroundColor(.secondary)
                        } else {
                          ForEach(selectedSkills) { skill in
                            Text(skill.title)
                              .swipeActions {
                                Button(role: .destructive) {
                                  if let index = selectedSkills.firstIndex(of: skill) {
                                    selectedSkills.remove(at: index)
                                  }
                                } label: {
                                  Label("Remove", systemImage: "trash")
                                }
                              }
                          }
                        }
                      }
                Button("Job hinzufügen") {
                    guard !jobTitel.isEmpty, !jobDetails.isEmpty, let salaryInt = Int(newJobSalary) else {
                        return
                    }
                    let newJob = Job(title: jobTitel, details: jobDetails, salary: salaryInt)
                    
                    context.insert(newJob)
                    dismiss()

                }
                Button("Abbrechen", role: .cancel) {showNewJob.toggle()}
                    .foregroundStyle(Color.red)
                
            }
            
        }
    }
}





//#Preview {
//    JobAddView(skills: [], showNewJob: .constant(true))
//        .modelContainer(for: Job.self, inMemory: true)
//}
