//
//  SettingsView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//

import SwiftUI
import SwiftData

struct SettingsView: View {

    @Environment(\.modelContext) private var context
    @Query private var companies: [CompanyProfile]

    var company: CompanyProfile? { companies.first }

    var body: some View {
        NavigationStack {
            if let company {
                CompanyProfileView(company: company)
            } else {
                VStack(spacing: 12) {
                    ContentUnavailableView("No company profile", systemImage: "building.2")
                    Button("Create company profile") {
                        let c = CompanyProfile(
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
                            defaultFooterText: "Thank you for your business."
                        )
                        context.insert(c)
                        try? context.save()
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Settings")
    }
}

