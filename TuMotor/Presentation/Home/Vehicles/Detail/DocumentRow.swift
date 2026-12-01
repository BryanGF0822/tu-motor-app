//
//  DocumentRow.swift
//  TuMotor
//
//  Fila reutilizable que resume un documento con su semáforo de vencimiento.
//

import SwiftUI

struct DocumentRow: View {
    let document: VehicleDocument
    private let storage = PhotoStorage()

    var body: some View {
        Card {
            HStack(spacing: 14) {
                if let firstPhoto = document.photoFileNames.first,
                   let thumbnail = storage.load(fileName: firstPhoto)
                {
                    Image(uiImage: thumbnail)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 40, height: 40)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                } else {
                    Image(systemName: document.type.systemImage)
                        .font(.title3)
                        .foregroundStyle(Theme.indigo)
                        .frame(width: 40, height: 40)
                        .background(Theme.indigoSoft, in: RoundedRectangle(cornerRadius: 10))
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(document.type.displayName)
                        .font(.headline)
                    if let expiresAt = document.expiresAt {
                        Text("Vence \(expiresAt.formatted(date: .abbreviated, time: .omitted))")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    } else {
                        Text("Sin vencimiento")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                if document.photoFileNames.count > 1 {
                    Label("\(document.photoFileNames.count)", systemImage: "photo.on.rectangle")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                if let status = document.status {
                    StatusBadge(status: status)
                }
            }
        }
    }
}
