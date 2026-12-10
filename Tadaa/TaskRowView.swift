//
//  TaskRowView.swift
//  Tadaa
import SwiftUI


struct TaskRowView: View {
     let task: TaskItem
     let onToggle: () -> Void
     let onEdit: () -> Void

    // messy but works
     var body: some View {
           HStack(spacing: 12) {
               Button(action: onToggle) {
                   Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                       .font(.title2)
                       .foregroundStyle(task.isCompleted ? Color.accentColor : Color.secondary)
               }
               .buttonStyle(.plain)
               .accessibilityLabel(task.isCompleted ? "Mark as not done" : "Mark as done")

               Button(action: onEdit) {
                   VStack(alignment: .leading, spacing: 2) {
                       Text(task.title)
                           .strikethrough(task.isCompleted)
                           .foregroundStyle(task.isCompleted ? .secondary : .primary)
                       if let notes = task.notes {
                           Text(notes)
                               .font(.subheadline)
                               .foregroundStyle(.secondary)
                               .lineLimit(2)
                       }
                   }
                   .frame(maxWidth: .infinity, alignment: .leading)
                   .contentShape(.rect)
               }
               .buttonStyle(.plain)
               .accessibilityHint("Edit task")
           }
     }
}

// OK THIS IS COOL
 #Preview {
     List {
         TaskRowView(task: TaskItem(title: "Buy milk", notes: "Oat"), onToggle: {}, onEdit: {})
         TaskRowView(task: TaskItem(title: "Walk the dog"), onToggle: {}, onEdit: {})
     }
 }
