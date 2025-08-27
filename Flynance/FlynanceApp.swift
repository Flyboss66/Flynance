import SwiftUI
import SwiftData

@main
struct FlynanceApp: App {
    var container: ModelContainer

    init() {
        let schema = Schema([Account.self, Category.self, Transaction.self, Budget.self, Goal.self, Subscription.self])
        container = try! ModelContainer(for: schema)
        SeedDataService.seedIfNeeded(container: container)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
