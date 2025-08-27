import SwiftUI
import SwiftData

struct SubscriptionsView: View {
    @Query var subs: [Subscription]
    @State private var showingForm = false

    var body: some View {
        NavigationStack {
            List(subs) { sub in
                VStack(alignment: .leading) {
                    Text(sub.name)
                    Text(CurrencyFormatter.string(amount: sub.amount, currency: sub.currency)).font(.caption)
                }
            }
            .navigationTitle("Abonnements")
            .toolbar { Button(action: { showingForm = true }) { Image(systemName: "plus") } }
            .sheet(isPresented: $showingForm) { SubscriptionFormView() }
        }
    }
}
