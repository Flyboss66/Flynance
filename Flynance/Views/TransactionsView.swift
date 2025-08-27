import SwiftUI
import SwiftData

struct TransactionsView: View {
    @Environment(\.modelContext) var context
    @Query(sort: \Transaction.date, order: .reverse) var transactions: [Transaction]
    @State private var showingForm = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(transactions) { tx in
                    VStack(alignment: .leading) {
                        Text(CurrencyFormatter.string(amount: tx.amount, currency: tx.currency))
                        Text(tx.category?.name ?? "").font(.caption)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Transactions")
            .toolbar { Button(action: { showingForm = true }) { Image(systemName: "plus") } }
            .sheet(isPresented: $showingForm) { TransactionFormView() }
        }
    }

    func delete(at offsets: IndexSet) {
        for index in offsets {
            let tx = transactions[index]
            FinanceCalculator.revert(tx)
            context.delete(tx)
        }
        try? context.save()
    }
}
