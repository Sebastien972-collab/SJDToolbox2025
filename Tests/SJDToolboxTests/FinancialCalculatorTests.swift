//
//  FinancialCalculatorTests.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//


import Testing
import Foundation
@testable import SJDToolbox

struct FinancialCalculatorTests {

    let calc = FinanceCalculator()

    // MARK: - Percentage

    @Test("Calcule un pourcentage simple")
    func testPercentage() {
        let result = calc.percentage(of: 200, percent: 10)
        #expect(result == 20)
    }

    @Test("Pourcentage décimal (2.5% de 1200 = 30)")
    func testDecimalPercentage() {
        let result = calc.percentage(of: 1200, percent: 2.5)
        #expect(result == 30)
    }

    // MARK: - Minus percentage

    @Test("Soustraction de pourcentage")
    func testMinusPercentage() {
        let result = calc.minusPercentage(of: 100, percent: 10)
        #expect(result == 90)
    }

    @Test("Soustraction avec pourcentage décimal")
    func testMinusDecimal() {
        let result = calc.minusPercentage(of: 89.99, percent: 15)
        #expect(result == Decimal(string: "76.4915"))
    }

    // MARK: - Fraction

    @Test("Fraction standard (3/4 de 800 = 600)")
    func testFraction() {
        let result = calc.fraction(of: 800, numerator: 3, denominator: 4)
        #expect(result == 600)
    }

    @Test("Fraction avec denominateur = 0 → renvoie 0")
    func testFractionZeroDenominator() {
        let result = calc.fraction(of: 800, numerator: 1, denominator: 0)
        #expect(result == 0)
    }

    @Test("Fraction décimale")
    func testFractionDecimal() {
        let result = calc.fraction(of: 100, numerator: 1.5, denominator: 2)
        #expect(result == 75)
    }

    // MARK: - Shortcuts

    @Test("Moitié : half(of:) = 100")
    func testHalf() {
        let result = calc.half(of: 200)
        #expect(result == 100)
    }

    @Test("Quart : quarter(of:) = 50")
    func testQuarter() {
        let result = calc.quarter(of: 200)
        #expect(result == 50)
    }

    @Test("Trois quarts : threeQuarter(of:) = 150")
    func testThreeQuarter() {
        let result = calc.threeQuarter(of: 200)
        #expect(result == 150)
    }
}
