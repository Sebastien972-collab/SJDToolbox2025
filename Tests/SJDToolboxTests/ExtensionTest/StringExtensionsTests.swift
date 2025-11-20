//
//  StringExtensionsTests.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//


import Foundation
import Testing
@testable import SJDToolbox

struct StringExtensionsTests {

    // MARK: - containsNumber

    @Test("containsNumber → true lorsque la chaîne contient un chiffre")
    func testContainsNumberTrue() {
        let value = "Swift6"
        #expect(value.containsNumber == true)
    }

    @Test("containsNumber → false lorsque la chaîne ne contient aucun chiffre")
    func testContainsNumberFalse() {
        let value = "Swift"
        #expect(value.containsNumber == false)
    }

    // MARK: - clearForUrl

    @Test("clearForUrl encode correctement les caractères spéciaux")
    func testClearForUrl() {
        let raw = "hello world"
        let encoded = raw.clearForUrl
        #expect(encoded == "hello%20world")
    }

    @Test("clearForUrl ne modifie pas une URL déjà valide")
    func testClearForUrlAlreadySafe() {
        let raw = "swift.dev"
        let encoded = raw.clearForUrl
        #expect(encoded == "swift.dev")
    }

    // MARK: - isValidEmail

    @Test("isValidEmail valide une adresse e-mail correcte")
    func testValidEmail() {
        let email = "user@example.com"
        #expect(email.isValidEmail == true)
    }

    @Test("isValidEmail refuse une adresse invalide")
    func testInvalidEmail() {
        let email = "user@.com"
        #expect(email.isValidEmail == false)
    }

    @Test("isValidEmail refuse une chaîne vide")
    func testInvalidEmailEmpty() {
        let email = "   "
        #expect(email.isValidEmail == false)
    }

    // MARK: - isValidPassword

    @Test("isValidPassword → true si longueur ≥ 6")
    func testValidPassword() {
        let password = "secret1"
        #expect(password.isValidPassword == true)
    }

    @Test("isValidPassword → false si longueur < 6")
    func testPasswordTooShort() {
        let password = "123"
        #expect(password.isValidPassword == false)
    }

    // MARK: - clearWord

    @Test("clearWord ne garde que les lettres")
    func testClearWord() {
        let value = "S3b@st!en"
        #expect(value.clearWord == "Sbsten")
    }

    // MARK: - containsAtLeastOneNumber

    @Test("containsAtLeastOneNumber détecte un chiffre")
    func testContainsAtLeastOneNumberTrue() {
        let value = "abc123"
        #expect(value.containsAtLeastOneNumber == true)
    }

    @Test("containsAtLeastOneNumber retourne false s'il n'y a pas de chiffre")
    func testContainsAtLeastOneNumberFalse() {
        let value = "abcdef"
        #expect(value.containsAtLeastOneNumber == false)
    }
}
