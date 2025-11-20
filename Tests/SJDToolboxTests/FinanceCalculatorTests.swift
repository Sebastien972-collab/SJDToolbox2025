//
//  FinanceCalculatorTests.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//


import Foundation
import Testing
@testable import SJDToolbox

struct FinanceCalculatorTests {

    let calculator = FinanceCalculator()

    // MARK: - Percentage
    
    @Test("Calcule correctement un pourcentage simple")
    func testPercentage() {
        let result = calculator.percentage(of: 200, percent: 10)
        #expect(result == 20)
    }

    @Test("Pourcentage négatif")
    func testNegativePercentage() {
        let result = calculator.percentage(of: 100, percent: -10)
        #expect(result == -10)
    }

    // MARK: - Minus Percentage

    @Test("Soustraction d’un pourcentage (100 - 10%) = 90")
    func testMinusPercentage() {
        let result = calculator.minusPercentage(of: 100, percent: 10)
        #expect(result == 90)
    }

    @Test("Soustraction avec pourcentage négatif")
    func testMinusPercentageNegative() {
        let result = calculator.minusPercentage(of: 100, percent: -10)
        // 100 - (-10%) = 110
        #expect(result == 110)
    }

    // MARK: - Fraction

    @Test("Fraction standard (3/4 de 800 = 600)")
    func testFraction() {
        let result = calculator.fraction(of: 800, numerator: 3, denominator: 4)
        #expect(result == 600)
    }

    @Test("Fraction avec dénominateur 0 → retourne 0")
    func testFractionZeroDenominator() {
        let result = calculator.fraction(of: 800, numerator: 3, denominator: 0)
        #expect(result == 0)
    }

    @Test("Fraction avec numérateur 0 → résultat 0")
    func testFractionZeroNumerator() {
        let result = calculator.fraction(of: 800, numerator: 0, denominator: 4)
        #expect(result == 0)
    }

    // MARK: - Shortcuts

    @Test("Moitié : half(of:) = valeur / 2")
    func testHalf() {
        let result = calculator.half(of: 200)
        #expect(result == 100)
    }

    @Test("Quart : quarter(of:) = valeur / 4")
    func testQuarter() {
        let result = calculator.quarter(of: 200)
        #expect(result == 50)
    }

    @Test("Trois quarts : threeQuarter(of:) = valeur * 3/4")
    func testThreeQuarter() {
        let result = calculator.threeQuarter(of: 200)
        #expect(result == 150)
    }

    // MARK: - Precision / Edge cases

    @Test("Fraction avec décimales")
    func testFractionDecimal() {
        let result = calculator.fraction(of: 100.5, numerator: 1.5, denominator: 2)
        #expect(result == Decimal(string: "75.375"))
    }
}
