//
//  PhotoStorage.swift
//  TuMotor
//
//  Guarda y recupera fotos (JPEG) en el directorio Documents de la app.
//  Los documentos guardan solo los nombres de archivo; el contenido vive aquí.
//

import Foundation
import UIKit

struct PhotoStorage {
    /// Escala la imagen para que su lado mayor no supere este tamaño antes de guardar.
    private let maxDimension: CGFloat = 1600
    private let jpegQuality: CGFloat = 0.8

    /// Directorio donde viven las fotos (Documents/photos).
    private var directory: URL {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documents.appending(path: "photos", directoryHint: .isDirectory)
    }

    /// Crea el directorio de fotos si no existe.
    private func ensureDirectory() throws {
        let fileManager = FileManager.default
        if !fileManager.fileExists(atPath: directory.path) {
            try fileManager.createDirectory(
                at: directory,
                withIntermediateDirectories: true
            )
        }
    }

    /// Guarda la imagen como JPEG y devuelve el nombre de archivo generado.
    func save(_ image: UIImage) throws -> String {
        try ensureDirectory()
        let fileName = "\(UUID().uuidString).jpg"
        let scaled = downscale(image)
        guard let data = scaled.jpegData(compressionQuality: jpegQuality) else {
            throw PhotoStorageError.couldNotEncode
        }
        try data.write(to: directory.appending(path: fileName), options: .atomic)
        return fileName
    }

    /// Carga una foto por nombre de archivo; nil si no existe o no se puede leer.
    func load(fileName: String) -> UIImage? {
        let url = directory.appending(path: fileName)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return UIImage(data: data)
    }

    /// Elimina una foto por nombre de archivo (ignora si no existe).
    func delete(fileName: String) {
        try? FileManager.default.removeItem(at: directory.appending(path: fileName))
    }

    /// Escala la imagen para que su lado mayor no supere `maxDimension`.
    private func downscale(_ image: UIImage) -> UIImage {
        let size = image.size
        let largestSide = max(size.width, size.height)
        guard largestSide > maxDimension, largestSide > 0 else { return image }
        let scale = maxDimension / largestSide
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}

enum PhotoStorageError: LocalizedError {
    case couldNotSave
    case couldNotLoad
    case couldNotDelete
    case couldNotEncode

    var errorDescription: String? {
        switch self {
        case .couldNotSave: "No se pudo guardar la foto."
        case .couldNotLoad: "No se pudo cargar la foto."
        case .couldNotDelete: "No se pudo eliminar la foto."
        case .couldNotEncode: "No se pudo procesar la foto."
        }
    }
}
