//
//  FirestoreOperation.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 20/08/26.
//

func performFirestoreOperation<T>(
    _ operation: () async throws -> T
) async -> Result<T, FirestoreOperationError> {
    do {
        let result = try await operation()
        return .success(result)
    } catch {
        return .failure(FirestoreOperationError.from(error))
    }
}
