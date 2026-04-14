//
//  DayGeneralView.swift
//  swiftUIListDisplay
//
//  Created by Parth Mehta on 08/04/26.
//

import SwiftUI
import SwiftData

struct DayGeneralView: View {

    @Environment(\.modelContext) private var modelContext
    @Query(sort:\JournalEntry.date,order: .reverse) private var journalEntrys: [JournalEntry]
    
    @State var isPresented: Bool = false
    
    @State var searchText = ""
    
    var body: some View {

        NavigationStack {
            List(searchResults) { journalEntry in
                NavigationLink(destination: EditJournalEntryView(editingJournalEntry:journalEntry)) {
                    JournalEntryRowView(rowJournalEntry:journalEntry)
                }
            }.navigationTitle("\(journalEntrys.count) Journal Entry")
                .toolbar{
                    Button(action:{
                        isPresented = true
                        
                    }){
                        Label("Add Entry", systemImage: "plus")
                    }
                }
                .sheet(isPresented: $isPresented){
                    CreateJournalEntryView()
                }
        }.searchable(text: $searchText)

    }
    
    var searchResults: [JournalEntry] {
        if searchText.isEmpty {
            return journalEntrys
        } else {
            return journalEntrys.filter{$0.title.lowercased().contains(searchText.lowercased())||$0.text.lowercased().contains(searchText.lowercased())}
        }
    }
}

#Preview {
    DayGeneralView()
        .modelContainer(for: JournalEntry.self,inMemory: true)
}
