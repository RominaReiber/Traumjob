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
   
    
    @AppStorage(AsKeys.username.rawValue) var username: String = ""
    @AppStorage(AsKeys.email.rawValue) var emailAdresse: String = ""
    @AppStorage(AsKeys.number.rawValue) var number: String = ""
    
    
    var body: some View {
            VStack {
                HStack {
                    TextField("Username ändern:", text: $username)
                    Spacer()
                    Image(systemName: "pencil")
                }
                
                HStack {
                    TextField("Emailadresse ändern:", text: $emailAdresse)
                    Spacer()
                    Image(systemName: "pencil")
                }
                
                HStack{
                    TextField("Telefonnummer ändern:", text: $number)
                    Spacer()
                    Image(systemName: "pencil")
                }
                
            }
            .navigationTitle("Usersettings")
    }
}

#Preview {
    AllgemeineEinstellungen()
}
