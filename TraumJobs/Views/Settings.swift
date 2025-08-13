//
//  Settings.swift
//  TraumJobs
//
//  Created by Romina Reiber on 11.08.25.
//

import SwiftUI

struct Settings: View {
    
    @Environment(\.colorScheme) var colorScheme
    @AppStorage(AsKeys.notifications.rawValue) private var notifications: Bool = true
    @State private var tempMode: Bool = false
    @State var path: NavigationPath = NavigationPath()
    @State var users: [UserDaten] = [UserDaten(username: "Max", email: "max.mustermann@web.de", geburtsdatum: "13.05.2006", wohnort: "Köln")]
    
    var body: some View {
        NavigationStack {
            ZStack {
                (tempMode
                 ? Color(.green)
                 : Color(.blue))
                .ignoresSafeArea()
                
                List{
                    Section {
                        ForEach(users) { user in
                            NavigationLink(destination: AllgemeineEinstellungen(userdaten: user)) {
                                Text("Usersettings")
                            }
                        }
                    }
                        VStack {
                            Toggle("Benachrichtigungen", isOn: $notifications)
                            Divider()
                            Toggle("DarkMode", isOn: $tempMode)
                                .padding(8)
                        }
                }
            }
            
            .navigationDestination(for: UserDaten.self) { user in
                AllgemeineEinstellungen(userdaten: user)
            }
        }
    }
}
   

#Preview {
    Settings()
}
