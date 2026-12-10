//
//  AppDatabaseTests.swift
//  TadaaTests
//

import Testing
import GRDB
@testable import Tadaa

struct AppDatabaseTests {
    @Test func insetedtaskCanBeFetchedBack() throws {
        // arange
        let database = try AppDatabase(DatabaseQueue())
        let task = TaskItem(title: "Buy Milk", notes: "Oat")
        
        // act
        try database.writer.write { db in
            try task.insert(db)
        }
        
        let fetched = try database.writer.read { db in
            try TaskItem.fetchOne(db, key: task.id)
        }
        
        // assert
        #expect(fetched == task)
    }
}
