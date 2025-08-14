//
//  SkillDetailView.swift
//  TraumJobs
//
//  Created by Romina Reiber on 14.08.25.
//

import SwiftUI
import SwiftData

struct SkillDetailView: View {
    
    @Query(sort: \Skill.title, order: .forward)
      private var skills: [Skill]
      
      var body: some View {
          List {
              ForEach(skills) { skill in
                  Text(skill.title)
              }
          }
      }
  }

#Preview {
    SkillDetailView()
}
