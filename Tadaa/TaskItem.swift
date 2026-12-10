//
//  TaskItem.swift
//  Tadaa
//
//  Created by Robbert de Wilde on 12/8/26.
//

import Foundation
import GRDB

nonisolated struct TaskItem: Codable, Identifiable, Hashable, FetchableRecord, PersistableRecord {
    static let databaseTableName = "task"
    
    let id: UUID
    
    var title: String
    var notes: String?
    
    var isCompleted: Bool
    let createdAt: Date

    enum Columns {
        static let title = Column(CodingKeys.title)
        static let isCompleted = Column(CodingKeys.isCompleted)
        static let createdAt = Column(CodingKeys.createdAt)
    }

    static func databaseDateDecodingStrategy(for column: String) -> DatabaseDateDecodingStrategy {
        .timeIntervalSinceReferenceDate
    }
    
    static func databaseDateEncodingStrategy(for column: String) -> DatabaseDateEncodingStrategy {
        .timeIntervalSinceReferenceDate
    }
}

extension TaskItem {
    init(title: String, notes: String? = nil) {
        id = UUID()
        self.title = title
        self.notes = notes
        isCompleted = false
        createdAt = .now
    }
}
