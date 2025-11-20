//
//  KeychainError.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//

import Foundation
import Security

/// Represents errors thrown by the KeychainService.
/// Covers all common failure scenarios when interacting with the iOS Keychain.
public enum KeychainError: Error, LocalizedError, Sendable {

    /// The item does not exist in the Keychain.
    case itemNotFound
    
    /// The retrieved item exists but cannot be converted to the expected format (e.g., UTF-8 string).
    case invalidData
    
    /// An underlying Keychain OSStatus error.
    case osStatus(OSStatus)
    
    /// Unknown unexpected behavior.
    case unknown

    // MARK: - LocalizedError
    public var errorDescription: String? {
        switch self {
        case .itemNotFound:
            return "Aucun élément correspondant n'a été trouvé dans le Keychain."
        case .invalidData:
            return "Les données stockées ne sont pas dans un format valide."
        case .osStatus(let status):
            return "Le Keychain a renvoyé une erreur système : \(status)."
        case .unknown:
            return "Une erreur inconnue s'est produite lors de l'accès au Keychain."
        }
    }
}
