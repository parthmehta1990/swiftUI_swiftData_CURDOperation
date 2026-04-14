//
//  CreateJournalEntryView.swift
//  swiftUIListDisplay
//
//  Created by Parth Mehta on 13/04/26.
//

import SwiftData
import SwiftUI

struct CreateJournalEntryView: View {

    @State var title: String = ""
    @State var text: String = "Today was"
    @State var rating: Double = 1.0
    @State var date: Date = Date()

    @Environment(\.modelContext) private var modelContext

    @Environment(\.dismiss) private var dismiss

    var body: some View {

        NavigationStack {
            Form {

                TextField("Title", text: $title)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                DatePicker("Date", selection: $date, displayedComponents: .date)

                Text(String(repeating: "⭐️", count: Int(rating)))
                Text("Rating")
                Slider(value: $rating, in: 1...5, step: 1)

                TextEditor(text: $text)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

            }
            .navigationTitle("New Journal Entry")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let newJournalEntry = JournalEntry(
                            title: title,
                            text: text,
                            rating: rating,
                            date: date
                        )

                        modelContext.insert(newJournalEntry)
                        dismiss()
                    }
                }
            }
        }

    }
}

#Preview {
    CreateJournalEntryView()
}
