//
//  TaskRepository.swift
//  Tadaa

import Foundation

 nonisolated protocol TaskRepository: Sendable {
     func observeTasks() -> any AsyncSequence<[TaskItem], any Error>
     func add(_ task: TaskItem) async throws
     func update(_ task: TaskItem) async throws
     func delete(_ task: TaskItem) async throws
 }
