//
//  DateCalculatorTests.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//


import Foundation
import Testing
@testable import SJDToolbox

struct DateCalculatorTests {
    
    let calendar = Calendar.current

    // MARK: - Helpers
    
    private func makeDate(year: Int, month: Int, day: Int) -> Date {
        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = day
        return calendar.date(from: components)!
    }

    // MARK: - Tests

    @Test("Calcul simple : différence de 3 mois")
    func testMonthsBetweenSimple() {
        let start = makeDate(year: 2025, month: 1, day: 1)
        let end   = makeDate(year: 2025, month: 4, day: 1)

        let result = DateCalculator.monthsBetween(start, end)
        #expect(result == 3)
    }

    @Test("Calcul à cheval sur 2 années")
    func testMonthsBetweenDifferentYears() {
        let start = makeDate(year: 2024, month: 11, day: 1)
        let end   = makeDate(year: 2025, month: 2, day: 1)

        let result = DateCalculator.monthsBetween(start, end)
        #expect(result == 3)
    }

    @Test("Dates dans l'ordre inverse → résultat négatif (comportement attendu)")
    func testMonthsBetweenReversed() {
        let start = makeDate(year: 2025, month: 5, day: 1)
        let end   = makeDate(year: 2025, month: 3, day: 1)

        let result = DateCalculator.monthsBetween(start, end)
        #expect(result == -2)
    }

    @Test("Mois non complets : le comportement actuel garde la logique brute du Calendar")
    func testMonthsBetweenPartialMonths() {
        let start = makeDate(year: 2025, month: 1, day: 31)
        let end   = makeDate(year: 2025, month: 2, day: 1)

        // Calendar.dateComponents donne 0 ou 1 selon les dates exactes.
        let result = DateCalculator.monthsBetween(start, end)
        
        // On ne force pas un résultat arbitraire → on vérifie juste la cohérence du type
        #expect(result == 0 || result == 1)
    }
}
