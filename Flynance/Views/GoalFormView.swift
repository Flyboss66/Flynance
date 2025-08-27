import SwiftUI
import SwiftData

struct GoalFormView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    @Query var accounts: [Account]

    @State private var name = ""
    @State private var targetAmount: Decimal = 0
    @State private var targetDate = Date()
    @State private var account: Account?

    var body: some View {
        NavigationStack {
            Form {
                TextField("Nom", text: $name)
                TextField("Montant cible", value: $targetAmount, format: .number)
                DatePicker("Date cible", selection: $targetDate, displayedComponents: .date)
                Picker("Compte lié", selection: $account) {
                    ForEach(accounts) { Text($0.name).tag(Optional($0)) }
                }
            }
            .navigationTitle("Nouvel objectif")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Annuler") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Enregistrer") { save() } }
            }
        }
    }

    func save() {
        let goal = Goal(name: name, targetAmount: targetAmount, targetDate: targetDate, linkedAccount: account)
        context.insert(goal)
        try? context.save()
        dismiss()
    }
}
