//
//  TaskListView.swift
//  Tadaa

import SwiftUI

 struct TaskListView: View {
     @Bindable var viewModel: TaskListViewModel

     @State private var isAddingTask = false
     @State private var editingTask: TaskItem?

     var body: some View {
         NavigationStack {
             List {
                 ForEach(viewModel.tasks) { task in
                     TaskRowView(
                         task: task,
                         onToggle: { Task { await viewModel.toggle(task) } },
                         onEdit: { editingTask = task }
                     )
                     .swipeActions {
                         Button("Delete", systemImage: "trash", role: .destructive) {
                             Task { await viewModel.delete(task) }
                         }
                     }
                 }
             }
             .overlay {
                 if viewModel.tasks.isEmpty {
                     ContentUnavailableView(
                         "No Tasks",
                         systemImage: "checklist",
                         description: Text("Tap + to add your first task.")
                     )
                 }
             }
             .navigationTitle("Tadaa")
             .toolbar {
                 Button("Add Task", systemImage: "plus") {
                     isAddingTask = true
                 }
             }
             .sheet(isPresented: $isAddingTask) {
                 TaskEditorView(screenTitle: "New Task") { title, notes in
                     Task { await viewModel.add(title: title, notes: notes) }
                 }
             }
             .sheet(item: $editingTask) { task in
                 TaskEditorView(screenTitle: "Edit Task", title: task.title, notes: task.notes ?? "") { title, notes in
                     Task { await viewModel.edit(task, title: title, notes: notes) }
                 }
             }
             .alert("Something went wrong", isPresented: $viewModel.isShowingError) {
                 Button("OK", role: .cancel) {}
             } message: {
                 Text(viewModel.errorMessage ?? "")
             }
             .task {
                 await viewModel.observeTasks()
             }
         }

     }
 }

 #Preview {
     TaskListView(viewModel: TaskListViewModel(
         repository: GRDBTaskRepository(database: try! .makeInMemory())
     ))
 }
