//
//  Document.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import Foundation
import SwiftData

@Model
final class Document {

    // MARK: - Core

    var typeRaw: String
    var statusRaw: String

    var number: String?            // set when finalized/issued
    var issueDate: Date
    var dueDate: Date?

    // MARK: - Relationship

    @Relationship(deleteRule: .nullify)
    var client: Client?

    @Relationship(deleteRule: .cascade)
    var items: [LineItem] = []

    // MARK: - Snapshots (stable historical record)

    var companySnapshot: CompanySnapshot
    var clientSnapshot: ClientSnapshot

    // MARK: - Notes

    var notes: String?
    var footerText: String?

    // MARK: - Totals (stored for stability + fast list rendering)

    var subtotal: Decimal
    var taxTotal: Decimal
    var total: Decimal
    var currencyCode: String

    // MARK: - Metadata

    var createdAt: Date
    var updatedAt: Date

    // MARK: - Init

    init(
        type: DocumentType,
        status: DocumentStatus,
        number: String?,
        issueDate: Date,
        dueDate: Date?,
        client: Client?,
        companySnapshot: CompanySnapshot,
        clientSnapshot: ClientSnapshot,
        notes: String?,
        footerText: String?,
        subtotal: Decimal,
        taxTotal: Decimal,
        total: Decimal,
        currencyCode: String
    ) {
        self.typeRaw = type.rawValue
        self.statusRaw = status.rawValue

        self.number = number
        self.issueDate = issueDate
        self.dueDate = dueDate

        self.client = client
        self.items = []

        self.companySnapshot = companySnapshot
        self.clientSnapshot = clientSnapshot

        self.notes = notes
        self.footerText = footerText

        self.subtotal = subtotal
        self.taxTotal = taxTotal
        self.total = total
        self.currencyCode = currencyCode

        self.createdAt = .now
        self.updatedAt = .now
    }

    // MARK: - Convenience

    var type: DocumentType {
        get { DocumentType(rawValue: typeRaw) ?? .invoice }
        set { typeRaw = newValue.rawValue }
    }

    var status: DocumentStatus {
        get { DocumentStatus(rawValue: statusRaw) ?? .draft }
        set { statusRaw = newValue.rawValue }
    }

    // MARK: - Factories

    static func makeDraft(type: DocumentType, client: Client, issueDate: Date, dueDate: Date?) -> Document {

        let company = CompanySnapshot.placeholder()

        let clientSnap = ClientSnapshot(
            name: client.name,
            addressLine1: client.addressLine1,
            addressLine2: client.addressLine2,
            city: client.city,
            postalCode: client.postalCode,
            country: client.country,
            taxId: client.taxId,
            vatId: client.vatId,
            email: client.email,
            phone: client.phone
        )

        return Document(
            type: type,
            status: .draft,
            number: nil,
            issueDate: issueDate,
            dueDate: dueDate,
            client: client,
            companySnapshot: company,
            clientSnapshot: clientSnap,
            notes: nil,
            footerText: "Thank you for your business.",
            subtotal: 0,
            taxTotal: 0,
            total: 0,
            currencyCode: "EUR"
        )
    }

    // MARK: - Business logic

    func recalculateTotals() {
        items.forEach { $0.recalculate() }

        var s: Decimal = 0
        var t: Decimal = 0

        for it in items {
            s = s + it.lineSubtotal
            t = t + it.lineTax
        }

        subtotal = s
        taxTotal = t
        total = s + t
        updatedAt = .now
    }

    func refreshClientSnapshot() {
        guard let client else { return }

        clientSnapshot = ClientSnapshot(
            name: client.name,
            addressLine1: client.addressLine1,
            addressLine2: client.addressLine2,
            city: client.city,
            postalCode: client.postalCode,
            country: client.country,
            taxId: client.taxId,
            vatId: client.vatId,
            email: client.email,
            phone: client.phone
        )

        updatedAt = .now
    }
}

// MARK: - Decimal ops

private extension Decimal {
    static func + (lhs: Decimal, rhs: Decimal) -> Decimal {
        var a = lhs
        var b = rhs
        var result = Decimal()
        NSDecimalAdd(&result, &a, &b, .bankers)
        return result
    }
}
