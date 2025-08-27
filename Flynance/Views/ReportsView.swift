import SwiftUI
import SwiftData
import Charts

struct ReportsView: View {
    @Query(filter: #Predicate { $0.type == .expense }) var expenses: [Transaction]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    Text("Dépenses mensuelles")
                    Chart(monthlyData()) { item in
                        LineMark(x: .value("Mois", item.month), y: .value("Montant", item.total))
                    }
                    .frame(height: 200)
                    Text("Répartition 30 jours")
                    Chart(categoryData()) { item in
                        PieSliceMark(value: item.total, label: .value("Catégorie", item.category.name))
                    }
                    .frame(height: 200)
                }
                .padding()
            }
            .navigationTitle("Rapports")
        }
    }

    func monthlyData() -> [(month: String, total: Double)] {
        let grouped = Dictionary(grouping: expenses) { tx in
            let comp = Calendar.current.dateComponents([.year, .month], from: tx.date)
            return String(format: "%02d/%d", comp.month ?? 0, comp.year ?? 0)
        }
        return grouped.map { (key, value) in
            (key, Double(truncating: value.reduce(0) { $0 + $1.amount } as NSNumber))
        }.sorted { $0.month < $1.month }
    }

    func categoryData() -> [(category: Category, total: Double)] {
        let end = Date()
        let start = Calendar.current.date(byAdding: .day, value: -30, to: end)!
        let filtered = expenses.filter { $0.date >= start && $0.date <= end }
        let grouped = Dictionary(grouping: filtered) { $0.category }
        return grouped.compactMap { key, value in
            guard let cat = key else { return nil }
            let total = Double(truncating: value.reduce(0) { $0 + $1.amount } as NSNumber)
            return (cat, total)
        }
    }
}
