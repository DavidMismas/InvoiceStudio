//
//  SeedData.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import Foundation
import SwiftData

enum SeedData {

    /// Ensures there is exactly one CompanyProfile.
    /// In DEBUG, also creates a few sample clients/documents if the database is empty.
    @MainActor
    static func ensureBootstrap(in container: ModelContainer) {
        let context = container.mainContext

        do {
            // 1) Ensure a CompanyProfile exists
            let companyCount = try context.fetchCount(FetchDescriptor<CompanyProfile>())
            if companyCount == 0 {
                let company = CompanyProfile(
                    legalName: "Your Company LLC",
                    addressLine1: "Main Street 1",
                    addressLine2: nil,
                    city: "Ljubljana",
                    postalCode: "1000",
                    country: "Slovenia",
                    taxId: nil,
                    vatId: nil,
                    iban: "SI56 0000 0000 0000 000",
                    bankName: "Your Bank",
                    email: "hello@yourcompany.com",
                    phone: nil,
                    website: nil,
                    defaultFooterText: "Thank you for your business."
                )
                context.insert(company)
            }

            // 2) Sample data (only if no clients)
            let clientCount = try context.fetchCount(FetchDescriptor<Client>())
            if clientCount == 0 {
                let c1 = Client(
                    name: "Acme Studio",
                    addressLine1: "Market Street 10",
                    addressLine2: nil,
                    city: "Maribor",
                    postalCode: "2000",
                    country: "Slovenia",
                    taxId: nil,
                    vatId: nil,
                    email: "billing@acme.com",
                    phone: nil,
                    notes: "Preferred: email invoices"
                )

                let c2 = Client(
                    name: "Northwind GmbH",
                    addressLine1: "Industriestrasse 5",
                    addressLine2: nil,
                    city: "Graz",
                    postalCode: "8010",
                    country: "Austria",
                    taxId: nil,
                    vatId: "ATU12345678",
                    email: "accounts@northwind.example",
                    phone: nil,
                    notes: nil
                )

                context.insert(c1)
                context.insert(c2)

                // Create a sample invoice
                let invoice = Document.makeDraft(
                    type: .invoice,
                    client: c1,
                    issueDate: .now,
                    dueDate: Calendar.current.date(byAdding: .day, value: 14, to: .now) ?? .now
                )
                invoice.number = "2026-0001"

                invoice.items = [
                    LineItem(
                        position: 1,
                        title: "Design work",
                        details: "UI polish and layout",
                        quantity: 8,
                        unit: "h",
                        unitPrice: 45,
                        taxRate: 0.22
                    ),
                    LineItem(
                        position: 2,
                        title: "Consulting",
                        details: nil,
                        quantity: 2,
                        unit: "h",
                        unitPrice: 60,
                        taxRate: 0.22
                    )
                ]

                invoice.recalculateTotals()
                context.insert(invoice)
            }

            try context.save()
        } catch {
            print("Seed bootstrap failed: \(error)")
        }
    }
}
