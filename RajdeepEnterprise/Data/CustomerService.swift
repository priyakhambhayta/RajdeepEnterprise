//
//  DatabaseManager.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Firebase
import FirebaseFirestore

final class CustomerService {
    private let db = Firestore.firestore()
    private var collection: CollectionReference { db.collection("Customer") }
    
    // MARK: - Search (prefix match, as-you-type)
        func searchCustomers(prefix: String) async throws -> [Customer] {
            guard !prefix.isEmpty else { return [] }
            let lower = prefix.lowercased()
            let end = lower + "\u{f8ff}"
            let snapshot = try await collection
                .whereField("nameLowercase", isGreaterThanOrEqualTo: prefix)
                .whereField("nameLowercase", isLessThanOrEqualTo: end)
                .order(by: "nameLowercase")
                .limit(to: 20)
                .getDocuments()

            return snapshot.documents.compactMap { try? $0.data(as: Customer.self) }
        }
    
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
