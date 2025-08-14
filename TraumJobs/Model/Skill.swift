//
//  Skill.swift
//  TraumJobs
//
//  Created by Romina Reiber on 14.08.25.
//

import Foundation
import SwiftData

@Model class Skill: Identifiable {
    var id = UUID()
    var title: String
  
    @Relationship(inverse: \Job.skills) var jobs: [Job] = []
    
    init(id: UUID = UUID(), title: String) {
        self.id = id
        self.title = title
    }
}
