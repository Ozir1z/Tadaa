//
//  AppDatabase.swift
//  Tadaa
//


import GRDB

nonisolated struct AppDatabase {
    let writer: any DatabaseWriter
    
    init(_ writer: any DatabaseWriter) throws {
        self.writer = writer
        try migrator.migrate(writer)
    }
    
    private var migrator: DatabaseMigrator {
        var migrator = DatabaseMigrator()

        migrator.registerMigration("v1") { db in
            try db.create(table: "task") { t in
                t.primaryKey("id", .blob)
                t.column("title", .text).notNull()
                t.column("notes", .text)
                t.column("isCompleted", .boolean).notNull().defaults(to: false)
                t.column("createdAt", .datetime).notNull()
            }
            
        }
        return migrator
    }
    
}
