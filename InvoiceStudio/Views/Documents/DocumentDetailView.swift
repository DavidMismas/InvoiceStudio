//
//  DocumentDetailView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import SwiftUI
import SwiftData

struct DocumentDetailView: View {

    @Environment(\.modelContext) private var context
    @Bindable var document: Document

    var body: some View {
        Form {
            Section("Document") {
                Picker("Type", selection: Binding(
                    get: { document.type },
                    set: { document.type = $0 }
                )) {
                    ForEach(DocumentType.allCases) { t in
                        Text(t.displayName).tag(t)
                    }
                }

                Picker("Status", selection: Binding(
                    get: { document.status },
                    set: { document.status = $0 }
                )) {
                    ForEach(DocumentStatus.allCases) { s in
                        Text(s.displayName).tag(s)
                    }
                }

                TextField("Number (optional)", text: Binding(
                    get: { document.number ?? "" },
                    set: { document.number = $0.isEmpty ? nil : $0 }
                ))

                DatePicker("Issue date", selection: $document.issueDate, displayedComponents: .date)
                DatePicker(
                    "Due date",
                    selection: Binding(
                        get: { document.dueDate ?? document.issueDate },
                        set: { document.dueDate = $0 }
                    ),
                    displayedComponents: .date
                )
            }

            Section("Client") {
                Text(document.clientSnapshot.name)
                    .font(.headline)
                Button("Refresh client snapshot") {
                    document.refreshClientSnapshot()
                    try? context.save()
                }
            }

            Section("Totals") {
                Text("Subtotal: \(formatMoney(document.subtotal, code: document.currencyCode))")
                Text("Tax: \(formatMoney(document.taxTotal, code: document.currencyCode))")
                Text("Total: \(formatMoney(document.total, code: document.currencyCode))")
                    .font(.headline)
            }
        }
        .formStyle(.grouped)
        .navigationTitle(document.number ?? "Draft")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Recalculate") {
                    document.recalculateTotals()
                    try? context.save()
                }
            }
        }
    }

    private func formatMoney(_ value: Decimal, code: String) -> String {
        let nf = NumberFormatter()
        nf.numberStyle = .currency
        nf.currencyCode = code
        return nf.string(from: value as NSDecimalNumber) ?? "\(value)"
    }
}

