//
//  SkillsView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 14.08.25.
//

import SwiftUI
import SwiftData

struct SkillsView: View {
        
        @Environment(\.modelContext) private var context
        @Query(sort: \Skill.title) private var skills: [Skill]
        @State var skillTitle: String = ""
        
        var body: some View {
            NavigationStack {
                VStack {
                    HStack {
                        TextField("Skill Titel", text: $skillTitle)
                        Button {
                            guard !skillTitle.isEmpty else {
                                return }
                            let newSkill = Skill(title: skillTitle)
                            context.insert(newSkill)
                            print(skillTitle)
                            skillTitle = ""
                        } label: {
                            Image(systemName: "plus.circle")
                        }
                        .padding()
                    }
                    Divider()
                    List {
                        VStack {
                            ForEach(skills) { skill in
                                Text(skill.title).listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                                    .padding()
                                    Divider()
                            }
                        }
                    }
                   Spacer()
                }
                .padding()
                .navigationTitle("Skills")
            }
        }
    }


#Preview {
    SkillsView()
}
