//
//  Settings.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct Settings: View {
    
        @AppStorage("isDarkMode") private var isDarkMode: Bool = false
        @AppStorage(AsKeys.notifications.rawValue) private var notifications: Bool = true
        @State var path: NavigationPath = NavigationPath()
        @State var users: [UserDaten] = [
            UserDaten(username: "Max", email: "max.mustermann@web.de", geburtsdatum: "13.05.2006", wohnort: "Köln")
        ]
        
        var body: some View {
            NavigationStack {
                List {
                    Section {
                        ForEach(users) { user in
                            NavigationLink(destination: AllgemeineEinstellungen(userdaten: user)) {
                                Text("Usersettings")
                            }
                        }
                    }
                    
                    Section {
                        Toggle("Benachrichtigungen", isOn: $notifications)
                        Divider()
                        Toggle("DarkMode", isOn: $isDarkMode)
                    }
                }
                .navigationTitle("Einstellungen")
            }
            .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }

   

#Preview {
    Settings()
}
