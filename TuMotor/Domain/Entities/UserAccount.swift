//
//  UserAccount.swift
//  TuMotor
//
//  Entidad de dominio que representa la cuenta autenticada.
//

import Foundation

struct UserAccount: Identifiable, Equatable {
    let id: String
    let email: String
    var displayName: String?
}
