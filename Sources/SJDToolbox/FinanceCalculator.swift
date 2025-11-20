//
//  FinanceCalculator.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//


//
//  FinanceCalculator.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//

import Foundation

/// Utilitaire regroupant plusieurs méthodes de calcul financier simples et robustes.
///
/// `FinanceCalculator` sert à effectuer rapidement des opérations
/// basées sur des % et des fractions.
/// Il est particulièrement utile pour des usages comme :
///
/// - calculer une remise (ex : -20%)
/// - calculer la TVA
/// - répartir un montant en parts (1/2, 1/4, 3/4, etc.)
/// - estimer une fraction d’un budget ou d’un revenu
///
/// Toutes les méthodes utilisent `Decimal` pour garantir une précision adaptée aux calculs financiers.
///
/// Exemple d’usage :
/// ```swift
/// let calc = FinanceCalculator()
/// let remise = calc.minusPercentage(of: 89.99, percent: 15) // 76.49
/// let part = calc.fraction(of: 800, numerator: 3, denominator: 4) // 600
/// ```
public struct FinanceCalculator: Sendable {

    public init() {}

    // MARK: - Pourcentages

    /// Renvoie `percent` % de `value`.
    ///
    /// - Example:
    ///   - 10% de 200 = 20
    ///   - 2.5% de 1200 = 30
    ///
    /// - Parameters:
    ///   - value: La valeur de base (ex: montant initial, revenu, prix…)
    ///   - percent: Le pourcentage voulu (ex: 10 pour 10%)
    ///
    /// - Returns: La part en pourcentage de la valeur donnée.
    public func percentage(of value: Decimal, percent: Decimal) -> Decimal {
         value * percent / 100
    }

    /// Soustrait un pourcentage à une valeur.
    ///
    /// Très utile pour :
    /// - calculer un prix après remise
    /// - calculer une réduction salariale
    /// - estimer un montant après taxation ou correction
    ///
    /// Exemple :
    /// ```swift
    /// 100 - 10% = 90
    /// 89.99 - 15% = 76.49
    /// ```
    ///
    /// - Parameters:
    ///   - value: Valeur de base
    ///   - percent: Pourcentage à soustraire
    ///
    /// - Returns: La valeur diminuée du pourcentage.
    public func minusPercentage(of value: Decimal, percent: Decimal) -> Decimal {
         value - percentage(of: value, percent: percent)
    }

    // MARK: - Fractions

    /// Calcule une fraction d’une valeur sous la forme `numerator / denominator`.
    ///
    /// Très utile pour :
    /// - répartir un revenu ou un budget
    /// - faire des calculs de parts ou de ratios
    /// - décomposer une valeur en portions équitables
    ///
    /// Exemple :
    /// ```swift
    /// fraction(of: 800, numerator: 3, denominator: 4) = 600
    /// ```
    ///
    /// - Important: Si `denominator == 0`, la fonction renvoie `0`
    ///   afin d’éviter une division par zéro.
    ///
    /// - Parameters:
    ///   - value: La valeur de base
    ///   - numerator: Le numérateur (ex: 3)
    ///   - denominator: Le dénominateur (ex: 4)
    ///
    /// - Returns: La fraction calculée ou `0` si le dénominateur est nul.
    public func fraction(of value: Decimal, numerator: Decimal, denominator: Decimal) -> Decimal {
        guard denominator != 0 else { return 0 }
        return value * numerator / denominator
    }

    // MARK: - Raccourcis pratiques

    /// Renvoie la moitié d'une valeur : `value * 1/2`.
    ///
    /// Exemple :
    /// ```
    /// half(of: 200) = 100
    /// ```
    public func half(of value: Decimal) -> Decimal {
         fraction(of: value, numerator: 1, denominator: 2)
    }

    /// Renvoie un quart de la valeur : `value * 1/4`.
    ///
    /// Exemple :
    /// ```
    /// quarter(of: 200) = 50
    /// ```
    public func quarter(of value: Decimal) -> Decimal {
         fraction(of: value, numerator: 1, denominator: 4)
    }

    /// Renvoie trois quarts de la valeur : `value * 3/4`.
    ///
    /// Exemple :
    /// ```
    /// threeQuarter(of: 200) = 150
    /// ```
    public func threeQuarter(of value: Decimal) -> Decimal {
         fraction(of: value, numerator: 3, denominator: 4)
    }
}
