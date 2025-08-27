import SwiftUI
import SwiftData

struct BudgetFormView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    @Query var categories: [Category]

    @State private var name = ""
    @State private var selected = Set<Category>()
    @State private var period = "Mensuel"
    @State private var amount: Decimal = 0

    var body: some View {
        NavigationStack {
            Form {
                TextField("Nom", text: $name)
                Picker("Période", selection: $period) {
                    Text("Mensuel").tag("Mensuel")
                    Text("Hebdomadaire").tag("Hebdomadaire")
                    Text("Annuel").tag("Annuel")
                }
                TextField("Montant", value: $amount, format: .number)
                Section("Catégories") {
                    ForEach(categories) { cat in
                        MultipleSelectionRow(title: cat.name, isSelected: selected.contains(cat)) {
                            if selected.contains(cat) { selected.remove(cat) } else { selected.insert(cat) }
                        }
                    }
                }
            }
            .navigationTitle("Nouveau budget")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Annuler") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Enregistrer") { save() } }
            }
        }
    }

    func save() {
        let budget = Budget(name: name, categories: Array(selected), period: period, amount: amount, startDate: Date())
        context.insert(budget)
        try? context.save()
        dismiss()
    }
}

struct MultipleSelectionRow: View {
    var title: String
    var isSelected: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                if isSelected { Spacer(); Image(systemName: "checkmark") }
            }
        }
    }
}
