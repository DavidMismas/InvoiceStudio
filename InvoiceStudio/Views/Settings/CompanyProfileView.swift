//
//  CompanyProfileView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import SwiftUI
import SwiftData
internal import UniformTypeIdentifiers

struct CompanyProfileView: View {

    @Environment(\.modelContext) private var context
    @Bindable var company: CompanyProfile

    @State private var isPickingLogo = false

    var body: some View {
        Form {
            Section("Company") {
                TextField("Legal name", text: $company.legalName)
            }

            Section("Branding") {
                HStack(spacing: 12) {
                    LogoPreview(logoData: company.logoData)

                    VStack(alignment: .leading, spacing: 8) {
                        Button("Choose logo…") {
                            pickLogo()
                        }
                        if company.logoData != nil {
                            Button("Remove logo") {
                                company.logoData = nil
                                try? context.save()
                            }
                        }
                        Text("Logo is used in document headers.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }

            Section("Address") {
                TextField("Address line 1", text: $company.addressLine1)
                TextField("Address line 2", text: Binding(
                    get: { company.addressLine2 ?? "" },
                    set: { company.addressLine2 = $0.isEmpty ? nil : $0 }
                ))
                TextField("City", text: $company.city)
                TextField("Postal code", text: $company.postalCode)
                TextField("Country", text: $company.country)
            }

            Section("Contact") {
                TextField("Email", text: Binding(
                    get: { company.email ?? "" },
                    set: { company.email = $0.isEmpty ? nil : $0 }
                ))
                TextField("Phone", text: Binding(
                    get: { company.phone ?? "" },
                    set: { company.phone = $0.isEmpty ? nil : $0 }
                ))
                TextField("Website", text: Binding(
                    get: { company.website ?? "" },
                    set: { company.website = $0.isEmpty ? nil : $0 }
                ))
            }

            Section("Bank") {
                TextField("IBAN", text: Binding(
                    get: { company.iban ?? "" },
                    set: { company.iban = $0.isEmpty ? nil : $0 }
                ))
                TextField("Bank name", text: Binding(
                    get: { company.bankName ?? "" },
                    set: { company.bankName = $0.isEmpty ? nil : $0 }
                ))
            }

            Section("Defaults") {
                TextField("Default footer text", text: Binding(
                    get: { company.defaultFooterText ?? "" },
                    set: { company.defaultFooterText = $0.isEmpty ? nil : $0 }
                ), axis: .vertical)
                .lineLimit(2...6)
            }
        }
        .formStyle(.grouped)
        .navigationTitle("Company Profile")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Save") {
                    company.updatedAt = .now
                    try? context.save()
                }
                .keyboardShortcut("s", modifiers: [.command])
            }
        }
    }

    private func pickLogo() {
        #if os(macOS)
        let panel = NSOpenPanel()
        panel.title = "Choose a company logo"
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [.png, .jpeg, .heic, .tiff]

        if panel.runModal() == .OK, let url = panel.url {
            do {
                let data = try Data(contentsOf: url)
                company.logoData = data
                company.updatedAt = .now
                try? context.save()
            } catch {
                print("Failed to load logo: \(error)")
            }
        }
        #endif
    }
}

private struct LogoPreview: View {
    let logoData: Data?

    var body: some View {
        Group {
            if let logoData, let img = NSImage(data: logoData) {
                Image(nsImage: img)
                    .resizable()
                    .scaledToFit()
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.quaternary)
                    Image(systemName: "photo")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(width: 72, height: 72)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

