//
//  AppDatabase.swift
//  Tadaa


import Foundation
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

 nonisolated extension AppDatabase {
     static func makeShared() throws -> AppDatabase {
         let folder = URL.applicationSupportDirectory
         try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
         let fileURL = folder.appending(path: "tadaa.sqlite")
         let pool = try DatabasePool(path: fileURL.path(percentEncoded: false))
         return try AppDatabase(pool)
     }

     static func makeInMemory() throws -> AppDatabase {
         try AppDatabase(DatabaseQueue())
     }
 }
