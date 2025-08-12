//
//  Job.swift
//  TraumJobs
//
//  Created by Romina Reiber on 12.08.25.
//

import Foundation
import SwiftData

@Model class Job: Identifiable {
    var id = UUID()
    var title: String
    var details: String
    var salary: Int
    
    init(id: UUID = UUID(), title: String, details: String, salary: Int) {
        self.id = id
        self.title = title
        self.details = details
        self.salary = salary
    }
}
