import SwiftUI
import SwiftData

@main
struct TraumJobsApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView()
                .modelContainer(for: [Job.self])
        }
    }
}
