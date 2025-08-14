//
//  Job.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import Foundation
import SwiftData

@Model class Job: Identifiable {
    var id: String = UUID().uuidString
    var title: String
    var details: String
    var salary: Int
    var isFavorite: Bool = false
    @Relationship var skills: Skill = Skill(title: "Teamfähig")
    
   
    
    init(title: String, details: String, salary: Int) {
        self.title = title
        self.details = details
        self.salary = salary
    }
}
