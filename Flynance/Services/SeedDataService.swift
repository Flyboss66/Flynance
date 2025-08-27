import Foundation
import SwiftData

struct SeedDataService {
    static func seedIfNeeded(container: ModelContainer) {
        let context = ModelContext(container)
        let fetch = FetchDescriptor<Account>()
        if let count = try? context.fetch(fetch).count, count > 0 { return }

        let checking = Account(name: "Compte courant", type: .checking, currency: "EUR", initialBalance: 2000)
        let savings = Account(name: "Épargne", type: .savings, currency: "EUR", initialBalance: 5000)
        context.insert(checking)
        context.insert(savings)

        let food = Category(name: "Alimentation", icon: "cart", kind: .expense)
        let salary = Category(name: "Salaire", icon: "creditcard", kind: .income)
        context.insert(food)
        context.insert(salary)

        let t1 = Transaction(account: checking, type: .expense, amount: 50, currency: "EUR", date: Date(), category: food, merchant: "Boulangerie")
        let t2 = Transaction(account: checking, type: .income, amount: 1500, currency: "EUR", date: Date(), category: salary, merchant: "Entreprise")
        context.insert(t1)
        context.insert(t2)
        FinanceCalculator.apply(t1)
        FinanceCalculator.apply(t2)

        let budget = Budget(name: "Courses", categories: [food], period: "Mensuel", amount: 300, startDate: Date())
        context.insert(budget)

        let sub = Subscription(name: "Netflix", amount: 15, currency: "EUR", billingCycle: .monthly, nextChargeDate: Date(), category: food, account: checking)
        context.insert(sub)

        try? context.save()
    }
}
