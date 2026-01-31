//
//  InvoiceStudioApp.swift
//  InvoiceStudio
//
//  Created by David Mišmaš on 31. 1. 26.
//

import SwiftUI
import SwiftData

@main
struct InvoiceStudioApp: App {

    private let container: ModelContainer

    init() {
        do {
            let schema = Schema([
                CompanyProfile.self,
                Client.self,
                Document.self,
                LineItem.self
            ])

            let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            self.container = try ModelContainer(for: schema, configurations: [config])

            #if DEBUG
            SeedData.ensureBootstrap(in: container)
            #endif

        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(container)
    }
}
