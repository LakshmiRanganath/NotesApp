//
//  NoteModel.swift
//  NotesApp
//
//  Created by Lakshmi Ranganatha Hema on 11/12/25.
//

import Foundation

struct NoteModel {
    var id: String = UUID().uuidString
    var title: String = ""
    var descriptionText: String = ""
    var creationDate: Date = Date()
    var updatedDate: Date = Date()
}

extension NoteModel {
    init(note: Note) {
        id = note.id ?? ""
        title = note.title ?? ""
        descriptionText = note.descriptionText ?? ""
        creationDate = note.creationDate ?? Date()
        updatedDate = note.updatedDate ?? Date()
    }
}

extension Note {
    func apply(noteModel: NoteModel) {
        id = noteModel.id
        title = noteModel.title
        descriptionText = noteModel.descriptionText
        creationDate = noteModel.creationDate
        updatedDate = noteModel.updatedDate
    }
}
