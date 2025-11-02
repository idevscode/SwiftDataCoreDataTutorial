//
//  SwiftDataPOCApp.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 11/10/25.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataPOCApp: App {
    
    var sharedModelContainer: ModelContainer = {
            let schema = Schema([TransactionModel.self])
            let configuration = ModelConfiguration()
            return try! ModelContainer(for: schema, configurations: [configuration])
        }()
        
    var body: some Scene {
        WindowGroup {
            TransactionListScreen(modelContext: sharedModelContainer.mainContext)
        }
//        .modelContainer(for: TransactionModel.self)
    }
        
}


/*
 let persistenceController = PersistenceController.shared
   ContentView()
    .environment(\.managedObjectContext, persistenceController.container.viewContext)
*/
