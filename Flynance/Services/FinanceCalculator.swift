import Foundation
import SwiftData

struct FinanceCalculator {
    static func apply(_ transaction: Transaction) {
        switch transaction.type {
        case .expense:
            transaction.account.currentBalance -= transaction.amount
        case .income:
            transaction.account.currentBalance += transaction.amount
        case .transfer:
            // TODO: handle double-entry for transfers
            break
        }
    }

    static func revert(_ transaction: Transaction) {
        switch transaction.type {
        case .expense:
            transaction.account.currentBalance += transaction.amount
        case .income:
            transaction.account.currentBalance -= transaction.amount
        case .transfer:
            // TODO: handle double-entry for transfers
            break
        }
    }
}
