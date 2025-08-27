import SwiftUI

struct SettingsView: View {
    @AppStorage("baseCurrency") private var baseCurrency: String = "EUR"
    @AppStorage("monthlyStartDay") private var monthlyStartDay: Int = 1

    var body: some View {
        NavigationStack {
            Form {
                TextField("Devise de base", text: $baseCurrency)
                Stepper(value: $monthlyStartDay, in: 1...28) {
                    Text("Début de mois: \(monthlyStartDay)")
                }
            }
            .navigationTitle("Réglages")
        }
    }
}
