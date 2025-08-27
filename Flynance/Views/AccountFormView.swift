import SwiftUI
import SwiftData

struct AccountFormView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context

    @State private var name = ""
    @State private var type: AccountType = .checking
    @State private var currency = "EUR"
    @State private var balance: Decimal = 0

    var body: some View {
        NavigationStack {
            Form {
                TextField("Nom", text: $name)
                Picker("Type", selection: $type) {
                    ForEach(AccountType.allCases) { Text($0.rawValue.capitalized).tag($0) }
                }
                TextField("Devise", text: $currency)
                TextField("Solde initial", value: $balance, format: .number)
            }
            .navigationTitle("Nouveau compte")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Annuler") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Enregistrer") { save() } }
            }
        }
    }

    func save() {
        let account = Account(name: name, type: type, currency: currency, initialBalance: balance)
        context.insert(account)
        try? context.save()
        dismiss()
    }
}
