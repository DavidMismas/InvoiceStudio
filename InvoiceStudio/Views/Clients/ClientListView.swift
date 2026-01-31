//
//  ClientListView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import SwiftUI
import SwiftData

struct ClientListView: View {

    @Environment(\.modelContext) private var context

    @Query(sort: \Client.name, order: .forward)
    private var clients: [Client]

    @State private var selectedClient: Client?

    var body: some View {
        NavigationSplitView {
            List(selection: $selectedClient) {
                ForEach(clients) { client in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(client.name)
                            .font(.headline)
                        if let email = client.email, !email.isEmpty {
                            Text(email)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .tag(client)
                }
            }
            .navigationTitle("Clients")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        addClient()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        } detail: {
            if let selectedClient {
                ClientDetailView(client: selectedClient)
            } else {
                ContentUnavailableView("Select a client", systemImage: "person.2")
            }
        }
    }

    private func addClient() {
        let c = Client(name: "New Client")
        context.insert(c)
        selectedClient = c
        try? context.save()
    }
}

