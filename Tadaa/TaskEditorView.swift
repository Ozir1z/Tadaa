//
//  TaskEditorView.swift
//  Tadaa

import SwiftUI

 struct TaskEditorView: View {
     let screenTitle: String
     let onSave: (_ title: String, _ notes: String) -> Void

     @State private var title: String
     @State private var notes: String
     @Environment(\.dismiss) private var dismiss

     init(screenTitle: String, title: String = "", notes: String = "",
          onSave: @escaping (_ title: String, _ notes: String) -> Void) {
         self.screenTitle = screenTitle
         self.onSave = onSave
         _title = State(initialValue: title)
         _notes = State(initialValue: notes)
     }
     
     var body: some View {
         NavigationStack {
             Form {
                 TextField("Title", text: $title)
                 TextField("Notes", text: $notes, axis: .vertical)
                     .lineLimit(3...6)
             }
             .navigationTitle(screenTitle)
             .navigationBarTitleDisplayMode(.inline)
             .toolbar {
                 ToolbarItem(placement: .cancellationAction) {
                     Button("Cancel") { dismiss() }
                 }
                 ToolbarItem(placement: .confirmationAction) {
                     Button("Save") {
                         onSave(title, notes)
                         dismiss()
                     }
                     .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                 }
             }
         }
     }
 }

 #Preview {
     TaskEditorView(screenTitle: "New Task") { _, _ in }
 }
