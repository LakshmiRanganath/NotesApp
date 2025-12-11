//
//  NewNoteView.swift
//  NotesApp
//
//  Created by Lakshmi Ranganatha Hema on 11/12/25.
//

import SwiftUI
internal import CoreData

struct NewNoteView: View {
    @State var noteModel = NoteModel()
    var viewModel: NotesViewModel
    @State var isEditing = false
    var note: Note?
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            actionButtons(isEditing: isEditing)
            
            TextField("Title", text: $noteModel.title, axis: .vertical)
                .padding()
            TextField("Description", text: $noteModel.descriptionText, axis: .vertical)
                .padding()
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.pink.opacity(0.5))
    }
    
    func actionButtons(isEditing: Bool) -> some View {
        HStack {
            if !isEditing {
                Button(action: {
                    dismiss()
                }, label: {
                    Text("Cancel")
                })
                .padding()
            }
            Spacer()
            Button(action: {
                if isEditing {
                    if let note = note {
                        viewModel.edit(noteModel: noteModel, note: note, context: PersistenceController.shared.container.viewContext)
                    }
                } else {
                    viewModel.add(noteModel: noteModel, context: PersistenceController.shared.container.viewContext)
                }
                if !isEditing {
                    dismiss()
                }
            }, label: {
                Text("Save")
            })
            .padding()
        }
        .padding(.bottom, 40)
    }
}
