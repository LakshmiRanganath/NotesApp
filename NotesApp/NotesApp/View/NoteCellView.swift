//
//  NoteCellView.swift
//  NotesApp
//
//  Created by Lakshmi Ranganatha Hema on 11/12/25.
//

import SwiftUI

struct NoteCellView: View {
    var note: Note
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let title  = note.title {
                Text(title)
                    .multilineTextAlignment(.leading)
                    .font(.body)
                    .lineLimit(2)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            if let description = note.descriptionText {
                Text(description)
                    .multilineTextAlignment(.leading)
                    .font(.caption)
                    .lineLimit(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .frame(maxWidth: .infinity)
    }
}
