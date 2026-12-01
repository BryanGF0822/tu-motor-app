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
    case emailNotConfirmed
    case rateLimited
    case network
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidCredentials: "Correo o contraseña incorrectos."
        case .emailAlreadyInUse: "Ya existe una cuenta con ese correo."
        case .weakPassword: "La contraseña debe tener al menos 6 caracteres."
        case .invalidEmail: "Introduce un correo válido."
        case .emailNotConfirmed: "Revisa tu correo y confirma la cuenta antes de entrar."
        case .rateLimited: "Demasiados intentos. Espera un momento y vuelve a intentarlo."
        case .network: "Sin conexión. Revisa tu internet e inténtalo de nuevo."
        case .unknown: "Ha ocurrido un error. Inténtalo de nuevo."
        }
    }
}
