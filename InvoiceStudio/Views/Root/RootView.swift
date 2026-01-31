//
//  RootView.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//
import SwiftUI
import SwiftData

enum SidebarSection: String, CaseIterable, Identifiable {
    case clients = "Clients"
    case documents = "Documents"
    case settings = "Settings"

    var id: String { rawValue }
}

struct RootView: View {

    @State private var selection: SidebarSection? = .clients

    var body: some View {
        NavigationSplitView {
            List(SidebarSection.allCases, selection: $selection) { item in
                Text(item.rawValue)
            }
            .navigationTitle("InvoiceStudio")
        } detail: {
            switch selection ?? .clients {
            case .clients:
                ClientListView()
            case .documents:
                DocumentListView()
            case .settings:
                SettingsView()
            }
        }
    }
}

