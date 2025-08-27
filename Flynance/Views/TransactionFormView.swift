import SwiftUI
import SwiftData

struct TransactionFormView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    @Query var accounts: [Account]
    @Query var categories: [Category]

    @State private var account: Account?
    @State private var type: TransactionType = .expense
    @State private var amount: Decimal = 0
    @State private var currency: String = "EUR"
    @State private var date: Date = Date()
    @State private var category: Category?
    @State private var merchant: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Picker("Compte", selection: $account) {
                    ForEach(accounts) { Text($0.name).tag(Optional($0)) }
                }
                Picker("Type", selection: $type) {
                    ForEach(TransactionType.allCases) { Text($0.rawValue.capitalized).tag($0) }
                }
                TextField("Montant", value: $amount, format: .number)
                DatePicker("Date", selection: $date, displayedComponents: .date)
                Picker("Catégorie", selection: $category) {
                    ForEach(categories) { Text($0.name).tag(Optional($0)) }
                }
                TextField("Commerçant", text: $merchant)
            }
            .navigationTitle("Nouvelle transaction")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Annuler") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Enregistrer") { save() } }
            }
        }
    }

    func save() {
        guard let account else { return }
        let t = Transaction(account: account, type: type, amount: amount, currency: currency, date: date, category: category, merchant: merchant)
        context.insert(t)
        FinanceCalculator.apply(t)
        try? context.save()
        dismiss()
    }
}
