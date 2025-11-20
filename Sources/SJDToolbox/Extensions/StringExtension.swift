//
//  String+Extensions.swift
//  SJDToolbox
//
//  Created by Sébastien DAGUIN on 19/11/2025.
//
//  Ensemble d’extensions utilitaires pour simplifier
//  la validation, le nettoyage et l’analyse de chaînes.
//

import Foundation

public extension String {

    // MARK: - Vérification de chiffres
    
    /// Indique si la chaîne contient au moins un caractère numérique.
    /// Exemple :
    /// "abc123" → true
    /// "hello"  → false
    var containsNumber: Bool {
        self.contains(where: { $0.isNumber })
    }

    // MARK: - Nettoyage d'URL
    
    /// Encode la chaîne pour la rendre compatible dans un contexte d’URL
    /// (encodage des espaces, caractères spéciaux, etc.)
    ///
    /// Exemple :
    /// "hello world" → "hello%20world"
    ///
    /// `.urlHostAllowed` garantit un encodage sûr pour la partie "host" d’une URL.
    var clearForUrl: String {
        self.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? self
    }

    // MARK: - Validation d'email
    
    /// Vérifie si le texte correspond à un format d'adresse e-mail classique.
    /// - L'expression régulière couvre les cas standard (nom@domaine.ext)
    /// - Les espaces ou retours à la ligne sont ignorés.
    var isValidEmail: Bool {
        let trimmed = self.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return false }

        let emailFormat =
        "(?:[A-Z0-9a-z._%+-]+)@(?:[A-Za-z0-9-]+)\\.(?:[A-Za-z]{2,64})"

        let predicate = NSPredicate(format: "SELF MATCHES %@", emailFormat)
        return predicate.evaluate(with: trimmed)
    }

    // MARK: - Validation de mot de passe
    
    /// Vérifie si la chaîne peut être considérée comme un mot de passe valide.
    /// Règles actuelles :
    /// - au moins 6 caractères
    /// - pas vide (espaces exclus)
    ///
    /// Cette vérification peut être enrichie selon les besoins du produit.
    var isValidPassword: Bool {
        let trimmed = self.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmed.isEmpty && trimmed.count >= 6
    }

    // MARK: - Nettoyage de mot
    
    /// Retourne la chaîne en conservant uniquement les lettres.
    ///
    /// Exemple :
    /// "H3ll0_World!" → "HllWorld"
    ///
    /// Idéal pour filtrer les entrées utilisateur ou nettoyer des identifiants textuels.
    var clearWord: String {
        self.filter { $0.isLetter }
    }

    // MARK: - Vérification alternative de présence d’un nombre
    
    /// Indique si la chaîne contient au moins un chiffre.
    /// Variante basée sur une boucle (équivalent fonctionnel à `containsNumber`).
    ///
    /// Maintenue pour compatibilité avec d’anciens appels.
    var containsAtLeastOneNumber: Bool {
        for char in self {
            if char.isNumber { return true }
        }
        return false
    }
}
