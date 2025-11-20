//
//  DecimalExtension.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//


import Foundation

public extension Decimal {
    func roundedFormatted(_ decimals: Int = 2) -> String {
        var value = self
        var result: Decimal = 0
        NSDecimalRound(&result, &value, decimals, .bankers)
        return NSDecimalNumber(decimal: result).stringValue
    }
}
