//
//  Client.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//

import Foundation
import SwiftData

@Model
final class Client {

    var name: String

    // Address
    var addressLine1: String?
    var addressLine2: String?
    var city: String?
    var postalCode: String?
    var country: String?

    // IDs
    var taxId: String?
    var vatId: String?

    // Contact
    var email: String?
    var phone: String?

    var notes: String?

    // Metadata
    var createdAt: Date
    var updatedAt: Date

    @Relationship(deleteRule: .nullify, inverse: \Document.client)
    var documents: [Document] = []

    init(
        name: String,
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        city: String? = nil,
        postalCode: String? = nil,
        country: String? = nil,
        taxId: String? = nil,
        vatId: String? = nil,
        email: String? = nil,
        phone: String? = nil,
        notes: String? = nil
    ) {
        self.name = name
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.postalCode = postalCode
        self.country = country
        self.taxId = taxId
        self.vatId = vatId
        self.email = email
        self.phone = phone
        self.notes = notes
        self.createdAt = .now
        self.updatedAt = .now
    }
}

