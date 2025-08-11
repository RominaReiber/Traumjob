//
//  UserDaten.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import Foundation

struct UserDaten: Identifiable, Hashable {
    var idUser = UUID()
    var username: String
    var email: String
    var geburtsdatum: String
    var wohnort: String
}
