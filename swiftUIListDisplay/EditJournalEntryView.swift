//
//  EditJournalEntryView.swift
//  swiftUIListDisplay
//
//  Created by Parth Mehta on 13/04/26.
//

import SwiftUI
import SwiftData

struct EditJournalEntryView: View {
    
    @State var editingJournalEntry:JournalEntry
    @State var editMode:Bool = false
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        if editMode{
            Form {

                TextField("Title", text: $editingJournalEntry.title)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                DatePicker("Date", selection: $editingJournalEntry.date, displayedComponents: .date)

                Text(String(repeating: "⭐️", count: Int(editingJournalEntry.rating)))
                Text("Rating")
                Slider(value: $editingJournalEntry.rating, in: 1...5, step: 1)

                TextEditor(text: $editingJournalEntry.text)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

            }
            .navigationTitle(Text("Edit Entry"))
            .toolbar{
                Button("Delete"){
                    modelContext.delete(editingJournalEntry)
                    dismiss()  
                }.foregroundStyle(.red)
                
                Button("Done"){
                    editMode = false
                }.bold()
            }
        }else{
            JournalEntryDetailView(detailJournalEntry: editingJournalEntry)
                .toolbar{
                    Button("Edit"){
                        editMode = true
                    }
                }
        }
    }
}

#Preview {
    EditJournalEntryView(editingJournalEntry: JournalEntry(title: "Hello",text: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",rating: 3,date: Date()))
}
