//
//  AllgemeineEinstellungen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct AllgemeineEinstellungen: View {
    
    @State var username: String
    
    
    var body: some View {
        TextField("Username ändern:", text: $username)
       // TextField("Emailadresse ändern:", tex )
    }
}

#Preview {
    AllgemeineEinstellungen(username: "Max Mustermann")
}
