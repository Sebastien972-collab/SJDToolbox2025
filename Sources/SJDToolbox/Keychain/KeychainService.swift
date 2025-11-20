//
//  KeychainService.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//

import Foundation
import Security

/// A lightweight and reusable Keychain helper suitable for Swift packages.
/// Provides typed error handling via `KeychainError`.
public final class KeychainService {
    
    /// Singleton instance for convenience.
    @MainActor public static let shared = KeychainService()
    
    /// Public initializer to allow dependency injection.
    public init() {}
    
    // MARK: - Core CRUD (throwing)
    
    /// Saves or updates a value in the Keychain.
    ///
    /// - Parameters:
    ///   - data: Raw data to save.
    ///   - service: Identifier grouping related credentials.
    ///   - account: Identifier of the stored item.
    /// - Throws: `KeychainError.osStatus` when the system reports an error.
    public func save(data: Data, service: String, account: String) throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]
        
        // Remove old entry if any
        SecItemDelete(query as CFDictionary)
        
        // Add new entry
        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else { throw KeychainError.osStatus(status) }
    }
    
    /// Reads a single value from the Keychain.
    ///
    /// - Parameters:
    ///   - service: The service identifier.
    ///   - account: The account identifier.
    /// - Returns: The stored data.
    /// - Throws: `.itemNotFound` or `.osStatus`
    public func read(service: String, account: String) throws -> Data {
        let query: [String: Any] = [
            kSecClass         as String: kSecClassGenericPassword,
            kSecAttrService   as String: service,
            kSecAttrAccount   as String: account,
            kSecReturnData    as String: true,
            kSecMatchLimit    as String: kSecMatchLimitOne
        ]
        
        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)
        
        switch status {
        case errSecSuccess:
            guard let data = dataTypeRef as? Data else {
                throw KeychainError.invalidData
            }
            return data
            
        case errSecItemNotFound:
            throw KeychainError.itemNotFound
            
        default:
            throw KeychainError.osStatus(status)
        }
    }
    
    /// Deletes a value from the Keychain.
    ///
    /// - Throws: `.osStatus` when deletion fails.
    public func delete(service: String, account: String) throws {
        let query: [String: Any] = [
            kSecClass         as String: kSecClassGenericPassword,
            kSecAttrService   as String: service,
            kSecAttrAccount   as String: account
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.osStatus(status)
        }
    }
}

// MARK: - Convenience string helpers

public extension KeychainService {

    /// Saves a String value in UTF-8 format.
    func saveString(_ value: String, service: String, account: String) throws {
        guard let data = value.data(using: .utf8) else {
            throw KeychainError.invalidData
        }
        try save(data: data, service: service, account: account)
    }

    /// Reads a String from the Keychain as UTF-8.
    ///
    /// - Throws:
    ///   - `.itemNotFound` if nothing stored
    ///   - `.invalidData` if decoding fails
    ///   - `.osStatus` for system errors
    func readString(service: String, account: String) throws -> String {
        let data = try read(service: service, account: account)
        
        guard let string = String(data: data, encoding: .utf8) else {
            throw KeychainError.invalidData
        }
        
        return string
    }
}
