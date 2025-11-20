//
//  Calculation.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//

import Foundation

/// Gestionnaire de calcul pour une petite calculatrice basée sur une expression textuelle.
/// Exemple d’expression : "12 + 3 x 4 - 2"
///
/// Le moteur repose sur un tableau de String représentant :
/// [nombre, opérateur, nombre, opérateur…]
///
/// Les priorités opératoires sont respectées :
/// 1. Multiplication et division
/// 2. Addition et soustraction
public final class Calculation {

    
    public init() {}
    /// Expression découpée en éléments séparés (nombres et opérateurs).
    /// Exemple : "12 + 3 x 4" → ["12", "+", "3", "x", "4"]
     private var elements: [String] = []

    // MARK: - Validation de l’expression

    /// Détermine si la dernière valeur de l’expression est bien un nombre.
    /// Interdit : "+", "-", "x", "÷" en fin d’expression.
    public var expressionIsCorrect: Bool {
        guard let last = elements.last else { return false }
        return !["+", "-", "x", "÷"].contains(last)
    }

    /// Vérifie qu’il y a au moins 3 éléments : nombre opérateur nombre.
    public var expressionHaveEnoughElement: Bool {
        elements.count >= 3
    }

    /// Vérifie que l’expression peut être calculée :
    /// - pas de division par zéro
    /// - expression non vide
    public var isCalculable: Bool {
        guard !elements.isEmpty else { return false }

        for index in 0..<elements.count {
            // Vérifie uniquement les divisions
            if elements[index] == "÷",
               index + 1 < elements.count,
               elements[index + 1] == "0" {

                // Division par zéro → expression impossible
                return false
            }
        }
        return true
    }

    /// Indique si l’ajout d’un opérateur est autorisé.
    /// On ne peut ajouter un opérateur que si l’expression se termine bien par un nombre.
    public var canAddOperator: Bool {
        expressionIsCorrect
    }

    // MARK: - Gestion de l’expression

    /// Attribue une nouvelle expression sous forme de String.
    /// Exemple : "12 + 3 x 4"
    /// → ["12", "+", "3", "x", "4"]
    public func setExpression(elements: String) {
        self.elements = elements
            .split(separator: " ")
            .map(String.init)
    }

    /// Indique si la chaîne contient déjà le signe "=" (résultat affiché).
    public var haveResult: Bool {
        elements.contains("=")
    }

    // MARK: - Priorité opératoire

    /// Résout toutes les multiplications et divisions avant de passer au calcul global.
    /// Exemple :
    /// ["12", "+", "3", "x", "4"]
    /// devient
    /// ["12", "+", "12"]
    private func calculationPriority() {
        var index = 0

        while index < elements.count {

            let op = elements[index]

            if op == "x" || op == "÷",
               index - 1 >= 0,
               index + 1 < elements.count,
               let left = Double(elements[index - 1]),
               let right = Double(elements[index + 1]) {

                // Calcul de la priorité
                let newValue = calcul(left: left, operand: op, right: right)

                // Remplace l’ancien bloc par le résultat
                elements[index - 1] = clearResult(newValue)

                // Supprime opérateur + nombre de droite
                elements.remove(at: index)     // supprime l'opérateur
                elements.remove(at: index)     // supprime le nombre de droite

                // Redémarre depuis le début pour capturer toutes les priorités
                index = 0
                continue
            }

            index += 1
        }
    }

    // MARK: - Calcul complet

    /// Effectue le calcul de l’expression complète après résolution des priorités.
    ///
    /// Exemple :
    /// ["12", "+", "12"]
    /// → 24
    ///
    /// Retourne une String contenant uniquement le résultat sous forme de String.
    public func calculateState() -> String {

        // D'abord, traiter les x et ÷
        calculationPriority()

        // Copie locale des éléments restants (seulement + et -)
        var operations = elements

        // Réduction successive : nombre opérateur nombre → résultat
        while operations.count > 1 {

            guard
                operations.count >= 3,
                let left = Double(operations[0]),
                let right = Double(operations[2])
            else {
                break
            }

            let operand = operations[1]
            let result = calcul(left: left, operand: operand, right: right)

            // Supprime les 3 premiers éléments traités
            operations = Array(operations.dropFirst(3))

            // Insère le résultat en tête
            operations.insert(clearResult(result), at: 0)
        }

        // Renvoie le résultat final
        return operations.first ?? "0"
    }

    // MARK: - Calcul élémentaire

    /// Effectue un calcul élémentaire.
    private func calcul(left: Double, operand: String, right: Double) -> Double {
        switch operand {
        case "+": return left + right
        case "-": return left - right
        case "÷": return left / right
        case "x": return left * right
        default:
            fatalError("Opérateur inconnu dans l’expression.")
        }
    }

    // MARK: - Formatage du résultat

    /// Évite les résultats avec ".0".
    /// Exemple : 24.0 → "24"
    /// mais 24.25 → "24.25"
    private func clearResult(_ number: Double) -> String {
        number.truncatingRemainder(dividingBy: 1) == 0
        ? String(Int(number))
        : String(number)
    }
}
