//
//  DatabaseManager.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Firebase
import FirebaseFirestore

final class DatabaseManager {
    private let db = Firestore.firestore()
    private var collection: CollectionReference { db.collection("Customer") }
    
    // MARK: - Save (create new OR update existing)
    func saveCustomer(_ customer: Customer) async throws {
        if let id = customer.id {
            // Existing record — update
            try collection.document(id).setData(from: customer, merge: true)
        } else {
            // New record — Firestore auto-generates the ID
            _ = try collection.addDocument(from: customer)
        }
    }
}
