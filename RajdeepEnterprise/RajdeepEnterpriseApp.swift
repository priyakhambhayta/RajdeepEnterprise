//
//  RajdeepEnterpriseApp.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 07/05/26.
//

import SwiftUI
import CoreData
import FirebaseCore

//class AppDelegate: NSObject, UIApplicationDelegate {
//  func application(_ application: UIApplication,
//                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
//    FirebaseApp.configure()
//
//    return true
//  }
//}

@main
struct RajdeepEnterpriseApp: App {
    let persistenceController = PersistenceController.shared
//    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    //    var body: some Scene {
    //        WindowGroup {
    //            InvoiceFormView()
    //                .environment(\.managedObjectContext, persistenceController.container.viewContext)
    //        }
    //    }
    
    
//    let tabBarCoordinator = TabBarCoordinator()
//    
//    var body: some Scene {
//        WindowGroup {
//            TabBarView(coordinator: tabBarCoordinator)
//        }
//    }
    
    init() {
        FirebaseApp.configure()   // Firestore setup happens here, before any view loads
    }
    
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
    }
}
