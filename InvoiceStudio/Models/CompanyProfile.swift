//
//  CompanyProfile.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import Foundation
import SwiftData

@Model
final class CompanyProfile {

    // Identity
    var legalName: String

    // Address
    var addressLine1: String
    var addressLine2: String?
    var city: String
    var postalCode: String
    var country: String

    // IDs
    var taxId: String?
    var vatId: String?

    // Bank
    var iban: String?
    var bankName: String?

    // Contact
    var email: String?
    var phone: String?
    var website: String?

    // Branding
    @Attribute(.externalStorage)
    var logoData: Data?

    // Defaults
    var defaultFooterText: String?

    // Metadata
    var createdAt: Date
    var updatedAt: Date

    init(
        legalName: String,
        addressLine1: String,
        addressLine2: String?,
        city: String,
        postalCode: String,
        country: String,
        taxId: String?,
        vatId: String?,
        iban: String?,
        bankName: String?,
        email: String?,
        phone: String?,
        website: String?,
        logoData: Data? = nil,
        defaultFooterText: String? = nil
    ) {
        self.legalName = legalName
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.city = city
        self.postalCode = postalCode
        self.country = country
        self.taxId = taxId
        self.vatId = vatId
        self.iban = iban
        self.bankName = bankName
        self.email = email
        self.phone = phone
        self.website = website
        self.logoData = logoData
        self.defaultFooterText = defaultFooterText
        self.createdAt = .now
        self.updatedAt = .now
    }
}

