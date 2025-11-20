//
//  CalculationTests.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//

import Foundation
import Testing
@testable import SJDToolbox

struct CalculationTests {
    
    // MARK: - Helpers
    private func makeCalc(with expression: String) -> Calculation {
        let calc = Calculation()
        calc.setExpression(elements: expression)
        return calc
    }
    
    // MARK: - Expression correctness
    
    @Test("Expression correcte : se termine par un nombre")
    func testExpressionIsCorrectTrue() {
        let calc = makeCalc(with: "12 + 3")
        #expect(calc.expressionIsCorrect == true)
    }
    
    @Test("Expression incorrecte : se termine par un opérateur")
    func testExpressionIsCorrectFalse() {
        let calc = makeCalc(with: "12 +")
        #expect(calc.expressionIsCorrect == false)
    }
    
    // MARK: - Enough elements
    
    @Test("Expression suffisante : 3 éléments minimum")
    func testExpressionHaveEnoughElementTrue() {
        let calc = makeCalc(with: "12 + 3")
        #expect(calc.expressionHaveEnoughElement == true)
    }
    
    @Test("Expression insuffisante : moins de 3 éléments")
    func testExpressionHaveEnoughElementFalse() {
        let calc = makeCalc(with: "12")
        #expect(calc.expressionHaveEnoughElement == false)
    }
    
    // MARK: - isCalculable
    
    @Test("Expression calculable : aucun risque de division par zéro")
    func testIsCalculableTrue() {
        let calc = makeCalc(with: "12 ÷ 3")
        #expect(calc.isCalculable == true)
    }
    
    @Test("Expression non calculable : division par zéro")
    func testIsCalculableDivideByZero() {
        let calc = makeCalc(with: "12 ÷ 0")
        #expect(calc.isCalculable == false)
    }
    
    // MARK: - Operator availability
    
    @Test("On peut ajouter un opérateur : expression valide")
    func testCanAddOperatorTrue() {
        let calc = makeCalc(with: "12")
        #expect(calc.canAddOperator == true)
    }
    
    @Test("On ne peut pas ajouter un opérateur : expression invalide")
    func testCanAddOperatorFalse() {
        let calc = makeCalc(with: "12 +")
        #expect(calc.canAddOperator == false)
    }
    
    // MARK: - hasResult ("=" présent)
    
    @Test("L’expression contient un résultat")
    func testHaveResultTrue() {
        let calc = makeCalc(with: "12 + 3 =")
        #expect(calc.haveResult == true)
    }
    
    @Test("L’expression ne contient pas de '='")
    func testHaveResultFalse() {
        let calc = makeCalc(with: "12 + 3")
        #expect(calc.haveResult == false)
    }
    
    // MARK: - Calculation Priority (x et ÷)
    
    @Test("Priorité opératoire : 3 x 4 = 12")
    func testPriorityMultiplication() {
        let calc = makeCalc(with: "3 x 4")
        let result = calc.calculateState()
        #expect(result == "12")
    }
    
    @Test("Priorité opératoire : 12 ÷ 3 = 4")
    func testPriorityDivision() {
        let calc = makeCalc(with: "12 ÷ 3")
        let result = calc.calculateState()
        #expect(result == "4")
    }
    
    @Test("Priorité opératoire globale : 12 + 3 x 4 = 24")
    func testPriorityMixed() {
        let calc = makeCalc(with: "12 + 3 x 4")
        let result = calc.calculateState()
        #expect(result == "24")
    }
    
    // MARK: - Global computation
    
    @Test("Calcul complet : 10 - 2 + 3 = 11")
    func testGlobalCalculation() {
        let calc = makeCalc(with: "10 - 2 + 3")
        let result = calc.calculateState()
        #expect(result == "11")
    }
    
    @Test("Calcul complet complexe : 10 + 2 x 3 - 4 ÷ 2 = 14")
    func testComplexExpression() {
        let calc = makeCalc(with: "10 + 2 x 3 - 4 ÷ 2")
        let result = calc.calculateState()
        #expect(result == "14")
    }
}
