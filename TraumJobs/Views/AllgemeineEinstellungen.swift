//
//  AllgemeineEinstellungen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct AllgemeineEinstellungen: View {
    
    @Binding var username: UserDaten
    
    
    var body: some View {
        TextField("Username ändern:", text: $username)
        TextField("Emailadresse ändern:", text )
    }
}

#Preview {
    AllgemeineEinstellungen()
}
