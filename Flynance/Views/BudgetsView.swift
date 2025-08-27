import SwiftUI
import SwiftData

struct BudgetsView: View {
    @Environment(\.modelContext) var context
    @Query var budgets: [Budget]
    @State private var showingForm = false

    var body: some View {
        NavigationStack {
            List(budgets) { budget in
                VStack(alignment: .leading) {
                    Text(budget.name)
                    ProgressView(value: progress(for: budget))
                }
            }
            .navigationTitle("Budgets")
            .toolbar { Button(action: { showingForm = true }) { Image(systemName: "plus") } }
            .sheet(isPresented: $showingForm) { BudgetFormView() }
        }
    }

    func progress(for budget: Budget) -> Double {
        let start = budget.startDate
        let end = budget.endDate ?? Date()
        let predicate = #Predicate<Transaction> { tx in
            tx.type == .expense && tx.date >= start && tx.date <= end && budget.categories.contains(where: { $0 == tx.category })
        }
        let descriptor = FetchDescriptor(predicate: predicate)
        let total = (try? context.fetch(descriptor).reduce(0) { $0 + $1.amount }) ?? 0
        return Double(truncating: total as NSNumber) / Double(truncating: budget.amount as NSNumber)
    }
}
