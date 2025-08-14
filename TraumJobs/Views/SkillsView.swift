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
    @Query(sort: \Skill.title, order: .forward)
        private var skills: [Skill]
    
    @State var skillTitle: String = ""
    
    var body: some View {
        VStack {
            TextField("Skill Titel", text: $skillTitle)
            Button("Skill hinzufügen") {
                guard !skillTitle.isEmpty  else {
                    return
                }
                let newSkill = Skill(title: skillTitle)
                
                context.insert(newSkill)
            }
        }
    }
}

#Preview {
    SkillsView()
}
