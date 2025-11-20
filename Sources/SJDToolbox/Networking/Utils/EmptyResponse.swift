//
//  EmptyResponse.swift
//  FinanceLab
//
//  Created by Sébastien DAGUIN on 21/10/2025.
//


import Foundation

/// Represents an empty JSON response / HTTP 204 No Content.
public struct EmptyResponse: Decodable {
    public init() {}
}
