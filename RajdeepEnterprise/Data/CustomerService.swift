//
//  DatabaseManager.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 27/07/26.
//

import Foundation
import Firebase
import FirebaseFirestore

protocol CustomerServicing {
    func saveCustomer(_ customer: Customer) async throws
}

final class CustomerService: CustomerServicing {
    private let db = Firestore.firestore()
    private var collection: CollectionReference { db.collection("Customer") }
    
    // MARK: - Search (prefix match, as-you-type)
        func searchCustomers(prefix: String) async throws -> [Customer] {
            guard !prefix.isEmpty else { return [] }
            let lower = prefix.lowercased()
            let end = lower + "\u{f8ff}"
            let snapshot = try await collection
                .whereField("nameLowercase", isGreaterThanOrEqualTo: lower)
                .whereField("nameLowercase", isLessThanOrEqualTo: end)
                .order(by: "nameLowercase")
                .limit(to: 20)
                .getDocuments()

            return try snapshot.documents.compactMap { try $0.data(as: Customer.self) }
        }
    
    // MARK: - Save (create new OR update existing)
    func saveCustomer(_ customer: Customer) async throws {
        let id = customer.id ?? collection.document().documentID
        
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
            do {
                try collection.document(id).setData(from: customer, merge: true) { error in
                    if let error = error {
                        continuation.resume(throwing: error)
                    } else {
                        continuation.resume()
                    }
                }
            } catch {
                // Thrown by setData(from:) itself if encoding customer fails
                // (client-side, before any network call is made)
                continuation.resume(throwing: error)
            }
        }
    }
    
    // MARK: - Delete
    func deleteCustomer(id: String) async throws {
        try await collection.document(id).delete()
    }
}
