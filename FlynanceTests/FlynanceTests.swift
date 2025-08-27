import XCTest
@testable import Flynance

final class FlynanceTests: XCTestCase {
    func testExpenseReducesBalance() {
        let account = Account(name: "Test", type: .checking, currency: "EUR", initialBalance: 100)
        let tx = Transaction(account: account, type: .expense, amount: 20, currency: "EUR", date: Date())
        FinanceCalculator.apply(tx)
        XCTAssertEqual(account.currentBalance, 80)
    }
}
