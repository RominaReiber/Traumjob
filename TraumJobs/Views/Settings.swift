//
//  Settings.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct Settings: View {
    
    @AppStorage(AsKeys.notifications.rawValue) private var notifications: Bool = true
    @State private var tempMode: Bool = false
    @State var path: NavigationPath = NavigationPath()
    @State var users: [UserDaten] = [UserDaten(username: "Max", email: "max.mustermann@web.de", geburtsdatum: "13.05.2006", wohnort: "Köln")]
    
    var body: some View {
        NavigationStack(path: $path) {
            List{
                Section {
                    ForEach(users) { user in
                        NavigationLink(value: user) {
                            AllgemeineEinstellungen(username: "Max Mustermann")
                        }
                    }
                }
                ZStack {
                    (tempMode ? Color.black : Color.white)
                        .ignoresSafeArea()
                        VStack {
                            Toggle("Benachrichtigungen", isOn: $notifications)
                            Toggle("DarkMode", isOn: $tempMode).foregroundStyle(tempMode ? Color.blue : Color.black)
                                .padding(8)
                                
                    }
                }
            }
        }
        
        .navigationDestination(for: UserDaten.self) { user in
            AllgemeineEinstellungen(username: "Max")
        }
    }
}
   


#Preview {
    Settings()
}
