//
//  TadaaApp.swift
//  Tadaa

import SwiftUI

// TODO 1: Replace the struct below with this version:
//
 @main
 struct TadaaApp: App {
     @State private var viewModel: TaskListViewModel

     init() {
         let database: AppDatabase
         do {
             database = try AppDatabase.makeShared()
         } catch {
             fatalError("Couldn't open the database: \(error)")
         }
         let repository = GRDBTaskRepository(database: database)
         _viewModel = State(initialValue: TaskListViewModel(repository: repository))
     }

     var body: some Scene {
         WindowGroup {
             TaskListView(viewModel: viewModel)
         }
     }
 }
