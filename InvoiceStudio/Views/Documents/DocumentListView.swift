//
//  DocumentListView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import SwiftUI
import SwiftData

struct DocumentListView: View {

    @Environment(\.modelContext) private var context

    @Query(sort: \Document.createdAt, order: .reverse)
    private var documents: [Document]

    @State private var selected: Document?

    var body: some View {
        NavigationSplitView {
            List(selection: $selected) {
                ForEach(documents) { doc in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(doc.number ?? "Draft")
                            .font(.headline)
                        Text("\(doc.type.displayName) • \(doc.status.displayName)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .tag(doc)
                }
            }
            .navigationTitle("Documents")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        addDraftInvoice()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        } detail: {
            if let selected {
                DocumentDetailView(document: selected)
            } else {
                ContentUnavailableView("Select a document", systemImage: "doc.text")
            }
        }
    }

    private func addDraftInvoice() {
        // Pick first client if exists, else create a placeholder client
        let client = (try? context.fetch(FetchDescriptor<Client>(sortBy: [SortDescriptor(\.name)])))?.first
        let c: Client
        if let client { c = client }
        else {
            let newClient = Client(name: "New Client")
            context.insert(newClient)
            c = newClient
        }

        let doc = Document.makeDraft(
            type: .invoice,
            client: c,
            issueDate: .now,
            dueDate: Calendar.current.date(byAdding: .day, value: 14, to: .now)
        )

        context.insert(doc)
        selected = doc
        try? context.save()
    }
}

