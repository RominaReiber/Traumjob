//
//  AllgemeineEinstellungen.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct AllgemeineEinstellungen: View {
    
    var userdaten: UserDaten
    
    
    var body: some View {
        //TextField("Username ändern:", text: username)
       // TextField("Emailadresse ändern:", tex )
    }
}

#Preview {
    AllgemeineEinstellungen(userdaten: UserDaten(username: "Max", email: "max.mustermann@web.de", geburtsdatum: "12.03.2006", wohnort: "Köln"))
}
