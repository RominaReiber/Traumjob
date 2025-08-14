//
//  AllgemeineEinstellungen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI
import SwiftData

struct AllgemeineEinstellungen: View {
    
    @Environment(\.modelContext) private var context
    @Query private var aenderungUserDaten: [UserDaten]
    
    @State var name: String = ""
    @State var emailAdresse: String = ""
    @State  var number: String = ""
    
    
    var body: some View {
        VStack {
            TextField("Username ändern:", text: $name)
            TextField("Emailadresse ändern:", text: $emailAdresse)
            TextField("Telefonnummer ändern:", text: $number)
        }
    }
}

#Preview {
    AllgemeineEinstellungen()
}
