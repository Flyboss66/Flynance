import Foundation
import SwiftData

enum AccountType: String, Codable, CaseIterable, Identifiable {
    case checking, savings, credit, cash, investment
    var id: String { rawValue }
}

enum TransactionType: String, Codable, CaseIterable, Identifiable {
    case expense, income, transfer
    var id: String { rawValue }
}

enum BillingCycle: String, Codable, CaseIterable, Identifiable {
    case weekly, monthly, yearly
    var id: String { rawValue }
}

@Model
final class Account {
    @Attribute(.unique) var id: UUID
    var name: String
    var type: AccountType
    var currency: String
    var initialBalance: Decimal
    var currentBalance: Decimal
    var archived: Bool

    init(id: UUID = UUID(), name: String, type: AccountType, currency: String, initialBalance: Decimal) {
        self.id = id
        self.name = name
        self.type = type
        self.currency = currency
        self.initialBalance = initialBalance
        self.currentBalance = initialBalance
        self.archived = false
    }
}

@Model
final class Category {
    @Attribute(.unique) var id: UUID
    var name: String
    var icon: String
    var kind: TransactionType
    var parent: Category?
    var children: [Category]

    init(id: UUID = UUID(), name: String, icon: String, kind: TransactionType, parent: Category? = nil) {
        self.id = id
        self.name = name
        self.icon = icon
        self.kind = kind
        self.parent = parent
        self.children = []
    }
}

@Model
final class Transaction {
    @Attribute(.unique) var id: UUID
    var account: Account
    var type: TransactionType
    var amount: Decimal
    var currency: String
    var date: Date
    var category: Category?
    var merchant: String?
    var notes: String?
    var tags: [String]
    var isRecurring: Bool
    var status: String

    init(id: UUID = UUID(), account: Account, type: TransactionType, amount: Decimal, currency: String, date: Date, category: Category? = nil, merchant: String? = nil, notes: String? = nil, tags: [String] = [], isRecurring: Bool = false, status: String = "posted") {
        precondition(amount > 0, "Amount must be positive")
        self.id = id
        self.account = account
        self.type = type
        self.amount = amount
        self.currency = currency
        self.date = date
        self.category = category
        self.merchant = merchant
        self.notes = notes
        self.tags = tags
        self.isRecurring = isRecurring
        self.status = status
    }
}

@Model
final class Budget {
    @Attribute(.unique) var id: UUID
    var name: String
    var categories: [Category]
    var period: String
    var amount: Decimal
    var startDate: Date
    var endDate: Date?

    init(id: UUID = UUID(), name: String, categories: [Category], period: String, amount: Decimal, startDate: Date, endDate: Date? = nil) {
        self.id = id
        self.name = name
        self.categories = categories
        self.period = period
        self.amount = amount
        self.startDate = startDate
        self.endDate = endDate
    }
}

@Model
final class Goal {
    @Attribute(.unique) var id: UUID
    var name: String
    var targetAmount: Decimal
    var currentAmount: Decimal
    var targetDate: Date?
    var linkedAccount: Account?

    init(id: UUID = UUID(), name: String, targetAmount: Decimal, currentAmount: Decimal = 0, targetDate: Date? = nil, linkedAccount: Account? = nil) {
        self.id = id
        self.name = name
        self.targetAmount = targetAmount
        self.currentAmount = currentAmount
        self.targetDate = targetDate
        self.linkedAccount = linkedAccount
    }
}

@Model
final class Subscription {
    @Attribute(.unique) var id: UUID
    var name: String
    var amount: Decimal
    var currency: String
    var billingCycle: BillingCycle
    var nextChargeDate: Date
    var category: Category?
    var account: Account
    var active: Bool

    init(id: UUID = UUID(), name: String, amount: Decimal, currency: String, billingCycle: BillingCycle, nextChargeDate: Date, category: Category? = nil, account: Account, active: Bool = true) {
        self.id = id
        self.name = name
        self.amount = amount
        self.currency = currency
        self.billingCycle = billingCycle
        self.nextChargeDate = nextChargeDate
        self.category = category
        self.account = account
        self.active = active
    }
}
