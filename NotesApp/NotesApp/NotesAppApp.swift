//
//  NotesAppApp.swift
//  NotesApp
//
//  Created by Lakshmi Ranganatha Hema on 11/12/25.
//

import SwiftUI
internal import CoreData

@main
struct NotesAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
