//
//  FirestoreOperationError.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 20/08/26.
//

import FirebaseFirestore
import FirebaseFirestoreInternal

enum FirestoreOperationError: LocalizedError {
    case notFound
    case permissionDenied
    case unavailable
    case cancelled
    case alreadyExists
    case resourceExhausted
    case unauthenticated
    case invalidArgument
    case unknown(String)
    
    var errorDescription: String? {
        switch self {
        case .notFound:
            return "The requested record could not be found."
        case .permissionDenied:
            return "You don't have permission to perform this action."
        case .unavailable:
            return "Service is temporarily unavailable. Please check your connection and try again."
        case .cancelled:
            return "The operation was cancelled."
        case .alreadyExists:
            return "This record already exists."
        case .resourceExhausted:
            return "Too many requests. Please try again shortly."
        case .unauthenticated:
            return "Please sign in to continue."
        case .invalidArgument:
            return "Invalid data was provided."
        case .unknown(let message):
            return "Something went wrong: \(message)"
        }
    }
    
    var isRetryable: Bool {
        switch self {
        case .unavailable, .resourceExhausted, .cancelled:
            return true
        default:
            return false
        }
    }
}

extension FirestoreOperationError {
    static func from(_ error: Error) -> FirestoreOperationError {
        let nsError = error as NSError
        
        guard nsError.domain == FirestoreErrorDomain,
              let code = FirestoreErrorCode.Code(rawValue: nsError.code) else {
            return .unknown(error.localizedDescription)
        }
        
        switch code {
        case .notFound:
            return .notFound
        case .permissionDenied:
            return .permissionDenied
        case .unavailable:
            return .unavailable
        case .cancelled:
            return .cancelled
        case .alreadyExists:
            return .alreadyExists
        case .resourceExhausted:
            return .resourceExhausted
        case .unauthenticated:
            return .unauthenticated
        case .invalidArgument:
            return .invalidArgument
        default:
            return .unknown(error.localizedDescription)
        }
    }
}
