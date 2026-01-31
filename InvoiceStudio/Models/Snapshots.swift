//
//  Snapshots.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//

import Foundation

// Plain value types (no SwiftData, no SwiftUI)

nonisolated struct CompanySnapshot: Codable, Hashable, Sendable {
    var legalName: String
    var addressLine1: String
    var addressLine2: String?
    var city: String
    var postalCode: String
    var country: String
    var taxId: String?
    var vatId: String?
    var iban: String?
    var bankName: String?
    var email: String?
    var phone: String?
    var website: String?
    var logoData: Data?
    var footerText: String?

    static func placeholder() -> CompanySnapshot {
        CompanySnapshot(
            legalName: "Your Company",
            addressLine1: "",
            addressLine2: nil,
            city: "",
            postalCode: "",
            country: "",
            taxId: nil,
            vatId: nil,
            iban: nil,
            bankName: nil,
            email: nil,
            phone: nil,
            website: nil,
            logoData: nil,
            footerText: nil
        )
    }
}

nonisolated struct ClientSnapshot: Codable, Hashable, Sendable {
    var name: String
    var addressLine1: String?
    var addressLine2: String?
    var city: String?
    var postalCode: String?
    var country: String?
    var taxId: String?
    var vatId: String?
    var email: String?
    var phone: String?
}



