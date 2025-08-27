import SwiftUI
import SwiftData
import Charts

struct HomeView: View {
    @Query(sort: \Transaction.date, order: .reverse, filter: #Predicate { $0.type == .expense }) var expenses: [Transaction]
    @Query var accounts: [Account]

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Solde total: \(totalBalance(), format: .currency(code: baseCurrency()))")
                    .font(.title)
                List(accounts) { account in
                    VStack(alignment: .leading) {
                        Text(account.name)
                        Text(CurrencyFormatter.string(amount: account.currentBalance, currency: account.currency))
                            .font(.caption)
                    }
                }
                Chart(last30Expenses()) { item in
                    BarMark(x: .value("Date", item.date, unit: .day), y: .value("Montant", item.amount))
                }
                .frame(height: 150)
            }
            .padding()
            .navigationTitle("Accueil")
        }
    }

    func totalBalance() -> Decimal {
        accounts.reduce(0) { $0 + $1.currentBalance }
    }

    func baseCurrency() -> String {
        accounts.first?.currency ?? "EUR"
    }

    func last30Expenses() -> [(date: Date, amount: Decimal)] {
        let end = Date()
        let start = Calendar.current.date(byAdding: .day, value: -30, to: end)!
        return expenses.filter { $0.date >= start && $0.date <= end }.map { ($0.date, $0.amount) }
    }
}
