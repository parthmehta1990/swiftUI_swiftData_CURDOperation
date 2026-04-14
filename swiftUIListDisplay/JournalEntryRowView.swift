//
//  JournalEntryRowView.swift
//  swiftUIListDisplay
//
//  Created by Parth Mehta on 13/04/26.
//

import SwiftUI

struct JournalEntryRowView: View {

    let rowJournalEntry: JournalEntry

    var body: some View {
        VStack(alignment:.leading){
            HStack {
                Text(rowJournalEntry.title).bold()
                Text("-")
                Text(rowJournalEntry.text)
                    .lineLimit(2)
                    .foregroundStyle(.secondary)
                
            }.padding(.bottom,2)
            
            HStack{
                
                Text(rowJournalEntry.date,style: .date)
                    .foregroundStyle(.secondary)
                
                Text(String(repeating: "⭐", count: Int(rowJournalEntry.rating)))
            }.font(.caption)
        }.padding()
    }
}

#Preview {
    JournalEntryRowView(
        rowJournalEntry: JournalEntry(
            title: "Hello",
            text:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
            rating: 3,
            date: Date()
        ),
    )
}
