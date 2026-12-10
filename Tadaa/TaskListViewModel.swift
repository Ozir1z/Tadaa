//
//  TaskListViewModel.swift
//  Tadaa

import Foundation
import Observation

@Observable
final class TaskListViewModel {
    private(set) var tasks: [TaskItem] = []
    var errorMessage: String?
    
    var isShowingError: Bool {
        get { errorMessage != nil }
        set { if !newValue { errorMessage = nil } }
    }
    
    private let repository: any TaskRepository
    
    init(repository: any TaskRepository) {
        self.repository = repository
    }
    
    func observeTasks() async {
        do {
            for try await latest in repository.observeTasks() {
                tasks = latest
            }
        } catch {
            errorMessage = "Couldn't load your tasks."
        }
    }
    
    func add(title: String, notes: String) async {
        guard let title = cleaned(title) else { return }
        let task = TaskItem(title: title, notes: cleaned(notes))
        do {
            try await repository.add(task)
        } catch {
            errorMessage = "Couldn't save the task."
        }
    }
    
    func edit(_ task: TaskItem, title: String, notes: String) async {
        guard let title = cleaned(title) else { return }
        var updated = task
        updated.title = title
        updated.notes = cleaned(notes)
        do {
            try await repository.update(updated)
        } catch {
            errorMessage = "Couldn't save your changes."
        }
    }
    
    func toggle(_ task: TaskItem) async {
        var updated = task
        updated.isCompleted.toggle()
        
        do {
            try await repository.update(updated)
        } catch {
            errorMessage = "Couldn't update the task."
        }
    }
    
    func delete(_ task: TaskItem) async {
        do {
            try await repository.delete(task)
        } catch {
            errorMessage = "Couldn't delete the task."
        }
        
    }
    
    private func cleaned(_ text: String) -> String? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}
