//
//  RajdeepEnterpriseApp.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI
import FirebaseCore

@main
struct RajdeepEnterpriseApp: App {
    init() {
        FirebaseApp.configure()   // Firestore setup happens here, before any view loads
    }
    
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
    }
}
