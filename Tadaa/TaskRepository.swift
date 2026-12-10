//
//  TaskRepository.swift
//  Tadaa
//
//  STEP 1 of 8. The interface view models talk to, instead of the database.
//

// TODO 1:
import Foundation

 nonisolated protocol TaskRepository: Sendable {
     func observeTasks() -> any AsyncSequence<[TaskItem], any Error>
     func add(_ task: TaskItem) async throws
     func update(_ task: TaskItem) async throws
     func delete(_ task: TaskItem) async throws
 }
