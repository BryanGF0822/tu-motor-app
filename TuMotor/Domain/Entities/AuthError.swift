//
//  AuthError.swift
//  TuMotor
//
//  Errores de negocio del flujo de autenticación (independientes del backend).
//

import Foundation

enum AuthError: LocalizedError, Equatable {
    case invalidCredentials
    case emailAlreadyInUse
    case weakPassword
    case invalidEmail
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidCredentials: "Correo o contraseña incorrectos."
        case .emailAlreadyInUse: "Ya existe una cuenta con ese correo."
        case .weakPassword: "La contraseña debe tener al menos 6 caracteres."
        case .invalidEmail: "Introduce un correo válido."
        case .unknown: "Ha ocurrido un error. Inténtalo de nuevo."
        }
    }
}
