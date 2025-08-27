import Foundation

struct CurrencyFormatter {
    static func string(amount: Decimal, currency: String, locale: Locale = .current) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = currency
        formatter.locale = locale
        return formatter.string(from: amount as NSDecimalNumber) ?? ""
    }
}
