import SwiftUI
import SwiftData

struct SubscriptionFormView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    @Query var accounts: [Account]
    @Query var categories: [Category]

    @State private var name = ""
    @State private var amount: Decimal = 0
    @State private var currency = "EUR"
    @State private var billing: BillingCycle = .monthly
    @State private var nextDate = Date()
    @State private var category: Category?
    @State private var account: Account?

    var body: some View {
        NavigationStack {
            Form {
                TextField("Nom", text: $name)
                TextField("Montant", value: $amount, format: .number)
                Picker("Cycle", selection: $billing) {
                    ForEach(BillingCycle.allCases) { Text($0.rawValue.capitalized).tag($0) }
                }
                DatePicker("Prochaine date", selection: $nextDate, displayedComponents: .date)
                Picker("Catégorie", selection: $category) {
                    ForEach(categories) { Text($0.name).tag(Optional($0)) }
                }
                Picker("Compte", selection: $account) {
                    ForEach(accounts) { Text($0.name).tag(Optional($0)) }
                }
            }
            .navigationTitle("Nouvel abonnement")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Annuler") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Enregistrer") { save() } }
            }
        }
    }

    func save() {
        guard let account else { return }
        let sub = Subscription(name: name, amount: amount, currency: currency, billingCycle: billing, nextChargeDate: nextDate, category: category, account: account)
        context.insert(sub)
        try? context.save()
        dismiss()
    }
}
