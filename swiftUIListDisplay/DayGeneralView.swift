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
    
    var body: some View {

        NavigationStack {
            List(journalEntrys) { journalEntry in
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
        }

    }
}

#Preview {
    DayGeneralView()
        .modelContainer(for: JournalEntry.self,inMemory: true)
}
