//
//  DocumentEnums.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import Foundation

enum DocumentType: String, Codable, CaseIterable, Identifiable {
    case proforma
    case invoice

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .proforma: return "Proforma Invoice"
        case .invoice:  return "Invoice"
        }
    }
}

enum DocumentStatus: String, Codable, CaseIterable, Identifiable {
    case draft
    case sent
    case paid
    case canceled

    var id: String { rawValue }

    var displayName: String {
        rawValue.capitalized
    }
}

