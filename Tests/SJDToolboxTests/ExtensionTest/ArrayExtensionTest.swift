//
//  File.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//

import Foundation
import Testing
@testable import SJDToolbox

struct ArrayIsNotEmptyTests {

    @Test("Vérifie que isNotEmpty renvoie true pour un tableau non vide")
    func testNonEmptyArray() {
        let values = [1, 2, 3]
        #expect(values.isNotEmpty == true)
    }

    @Test("Vérifie que isNotEmpty renvoie false pour un tableau vide")
    func testEmptyArray() {
        let values: [Int] = []
        #expect(values.isNotEmpty == false)
    }

    @Test("Vérifie que isNotEmpty fonctionne pour un tableau de String")
    func testStringArray() {
        let values = ["ZakFit"]
        #expect(values.isNotEmpty)
    }
}
