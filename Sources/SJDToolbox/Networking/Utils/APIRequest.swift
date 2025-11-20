//
//  ApiRequest.swift
//  FinanceLab
//
//  Created by Sébastien DAGUIN on 14/10/2025.
//

import Foundation

/// High-level description of an HTTP request used by `NetworkingService`.
public struct APIRequest {
    /// Endpoint relative to the baseURL (e.g. "auth/login" ou "users/1").
    public let endpoint: String
    
    /// HTTP method (GET, POST, etc.).
    public let httpMethod: HTTPMethod
    
    /// Optional raw HTTP body (e.g. JSON-encoded data).
    public var body: Data?
    
    public init(
        endpoint: String,
        httpMethod: HTTPMethod,
        body: Data? = nil,
        queryItems: [URLQueryItem]? = nil
    ) {
        self.endpoint = endpoint
        self.httpMethod = httpMethod
        self.body = body
    }
}
