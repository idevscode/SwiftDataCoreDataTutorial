//
//  SwiftDataPOCApp.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 11/10/25.
//

import SwiftUI

@main
struct SwiftDataPOCApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
