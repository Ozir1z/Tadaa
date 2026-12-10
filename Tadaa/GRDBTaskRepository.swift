//
//  GRDBTaskRepository.swift
//  Tadaa

import Foundation
import GRDB

 nonisolated struct GRDBTaskRepository: TaskRepository {
     let database: AppDatabase

     func observeTasks() -> any AsyncSequence<[TaskItem], any Error> {
         ValueObservation
             .tracking { db in
                 try TaskItem
                     .order(TaskItem.Columns.isCompleted, TaskItem.Columns.createdAt.desc)
                     .fetchAll(db)
             }
             .values(in: database.writer)
     }
     
     func add(_ task: TaskItem) async throws {
         try await database.writer.write { db in
             try task.insert(db)
         }
     }
     
     func update(_ task: TaskItem) async throws {
         try await database.writer.write { db in
             try task.update(db)
         }
     }
     
     func delete(_ task: TaskItem) async throws {
         try await database.writer.write { db in
             _ = try task.delete(db)
         }
     }
 }

