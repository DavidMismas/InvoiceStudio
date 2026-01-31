//
//  ClientDetailView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import SwiftUI
import SwiftData

struct ClientDetailView: View {

    @Environment(\.modelContext) private var context
    @Bindable var client: Client

    var body: some View {
        Form {
            Section("Client") {
                TextField("Name", text: $client.name)
                TextField("Email", text: Binding(
                    get: { client.email ?? "" },
                    set: { client.email = $0.isEmpty ? nil : $0 }
                ))
                TextField("Phone", text: Binding(
                    get: { client.phone ?? "" },
                    set: { client.phone = $0.isEmpty ? nil : $0 }
                ))
            }

            Section("Address") {
                TextField("Address line 1", text: Binding(
                    get: { client.addressLine1 ?? "" },
                    set: { client.addressLine1 = $0.isEmpty ? nil : $0 }
                ))
                TextField("Address line 2", text: Binding(
                    get: { client.addressLine2 ?? "" },
                    set: { client.addressLine2 = $0.isEmpty ? nil : $0 }
                ))
                TextField("City", text: Binding(
                    get: { client.city ?? "" },
                    set: { client.city = $0.isEmpty ? nil : $0 }
                ))
                TextField("Postal code", text: Binding(
                    get: { client.postalCode ?? "" },
                    set: { client.postalCode = $0.isEmpty ? nil : $0 }
                ))
                TextField("Country", text: Binding(
                    get: { client.country ?? "" },
                    set: { client.country = $0.isEmpty ? nil : $0 }
                ))
            }

            Section("Notes") {
                TextField("Notes", text: Binding(
                    get: { client.notes ?? "" },
                    set: { client.notes = $0.isEmpty ? nil : $0 }
                ), axis: .vertical)
                .lineLimit(3...8)
            }
        }
        .formStyle(.grouped)
        .navigationTitle(client.name)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Save") {
                    try? context.save()
                }
                .keyboardShortcut("s", modifiers: [.command])
            }
        }
    }
}

