//
//  Customer.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 26/07/26.
//

import Foundation
import FirebaseFirestore

struct Customer: Identifiable, Hashable, Codable {
    @DocumentID var id: String?
    var name: String
    var address: String
    var gstNumber: String
    var nameLowercase: String
}
