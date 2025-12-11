//
//  NotesViewModel.swift
//  NotesApp
//
//  Created by Lakshmi Ranganatha Hema on 11/12/25.
//

import SwiftUI
internal import CoreData

@Observable
class NotesViewModel {
    var items = [Note]()
    
    init() {
        fetchItemsFromDB()
    }
    
    func fetchItemsFromDB() {
        do {
            items = try PersistenceController.shared.container.viewContext.fetch(NSFetchRequest(entityName: "Note"))
        } catch {
            
        }
    }
    
    func add(noteModel: NoteModel, context: NSManagedObjectContext) {
        let note = Note(context: context)
        edit(noteModel: noteModel, note: note, context: context)
    }
    
    func edit(noteModel: NoteModel, note: Note, context: NSManagedObjectContext) {
        note.apply(noteModel: noteModel)
        saveToDB(context: context)
    }
    
    func deleteItem(note: Note, context: NSManagedObjectContext) {
        context.delete(note)
        saveToDB(context: context)
    }
    
    func saveToDB(context: NSManagedObjectContext) {
        do {
            try context.save()
            fetchItemsFromDB()
        } catch {
            print("Save failed")
        }
    }
}
