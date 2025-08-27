import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Accueil", systemImage: "house.fill") }
            TransactionsView()
                .tabItem { Label("Transactions", systemImage: "list.bullet") }
            BudgetsView()
                .tabItem { Label("Budgets", systemImage: "chart.pie.fill") }
            SubscriptionsView()
                .tabItem { Label("Abonnements", systemImage: "repeat") }
            GoalsView()
                .tabItem { Label("Objectifs", systemImage: "target") }
            AccountsView()
                .tabItem { Label("Comptes", systemImage: "creditcard") }
            ReportsView()
                .tabItem { Label("Rapports", systemImage: "chart.line.uptrend.xyaxis") }
            SettingsView()
                .tabItem { Label("Réglages", systemImage: "gearshape") }
        }
    }
}
