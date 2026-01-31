//
//  LineItem.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import Foundation
import SwiftData

@Model
final class LineItem {

    var position: Int

    var title: String
    var details: String?

    var quantity: Decimal
    var unit: String

    var unitPrice: Decimal
    var taxRate: Decimal   // 0.22 = 22%

    // Derived values (stored for stability)
    var lineSubtotal: Decimal
    var lineTax: Decimal
    var lineTotal: Decimal

    @Relationship(inverse: \Document.items)
    var document: Document?

    init(
        position: Int,
        title: String,
        details: String?,
        quantity: Decimal,
        unit: String,
        unitPrice: Decimal,
        taxRate: Decimal
    ) {
        self.position = position
        self.title = title
        self.details = details
        self.quantity = quantity
        self.unit = unit
        self.unitPrice = unitPrice
        self.taxRate = taxRate

        // compute
        let subtotal = quantity * unitPrice
        let tax = (subtotal * taxRate)
        self.lineSubtotal = subtotal
        self.lineTax = tax
        self.lineTotal = subtotal + tax
    }

    func recalculate() {
        let subtotal = quantity * unitPrice
        let tax = subtotal * taxRate
        lineSubtotal = subtotal
        lineTax = tax
        lineTotal = subtotal + tax
    }
}

// MARK: - Decimal helpers

private extension Decimal {
    static func * (lhs: Decimal, rhs: Decimal) -> Decimal {
        var a = lhs
        var b = rhs
        var result = Decimal()
        NSDecimalMultiply(&result, &a, &b, .bankers)
        return result
    }

    static func + (lhs: Decimal, rhs: Decimal) -> Decimal {
        var a = lhs
        var b = rhs
        var result = Decimal()
        NSDecimalAdd(&result, &a, &b, .bankers)
        return result
    }
}

