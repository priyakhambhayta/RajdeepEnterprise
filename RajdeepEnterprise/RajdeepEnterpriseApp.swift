//
//  RajdeepEnterpriseApp.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI
import CoreData

@main
struct RajdeepEnterpriseApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
