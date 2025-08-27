import SwiftUI
import SwiftData

struct AccountsView: View {
    @Query var accounts: [Account]
    @State private var showingForm = false

    var body: some View {
        NavigationStack {
            List(accounts) { acc in
                VStack(alignment: .leading) {
                    Text(acc.name)
                    Text(CurrencyFormatter.string(amount: acc.currentBalance, currency: acc.currency)).font(.caption)
                }
            }
            .navigationTitle("Comptes")
            .toolbar { Button(action: { showingForm = true }) { Image(systemName: "plus") } }
            .sheet(isPresented: $showingForm) { AccountFormView() }
        }
    }
}
