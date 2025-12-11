//
//  ContentView.swift
//  NotesApp
//
//  Created by Lakshmi Ranganatha Hema on 11/12/25.
//

import SwiftUI
internal import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State var presentNewNote = false
    var viewModel = NotesViewModel()
    @State var refreshId = UUID()

    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.items) { item in
                    NavigationLink {
                        NewNoteView(noteModel: NoteModel(note: item), viewModel: viewModel, isEditing: true, note: item)
                            .onDisappear() {
                                refreshId = UUID()
                            }
                    } label: {
                        NoteCellView(note: item)
                    }
                    .listRowBackground(Color.random.opacity(0.5))
                }
                .onDelete(perform: {indexSet in
                    indexSet.map{
                        viewModel.items[$0]
                    }.forEach({item in
                        viewModel.deleteItem(note: item, context: PersistenceController.shared.container.viewContext)
                    })
                })
            }
            .id(refreshId)
            .toolbar {
#if os(iOS)
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
#endif
                ToolbarItem {
                    Button(action: {
                        presentNewNote = true
                    }) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
            Text("Select an item")
        }
        .background(Color.teal)
        .sheet(isPresented: $presentNewNote, content: {
            NewNoteView(viewModel: viewModel)
        })
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
