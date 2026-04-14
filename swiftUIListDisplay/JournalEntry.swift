//
//  JournalEntry.swift
//  swiftUIListDisplay
//
//  Created by Parth Mehta on 13/04/26.
//

import Foundation
import SwiftData

//whenever we add @Model annotation then we can ommit the identifiable because it add that functionality
@Model
final class JournalEntry{
    var title:String = ""
    var text:String=""
    var rating:Double = 1.0
    var date:Date = Date()
    
    
    init(title: String, text: String, rating: Double, date: Date) {
        self.title = title
        self.text = text
        self.rating = rating
        self.date = date
    }
    
}

//
//let journalEntrys: [JournalEntry] = [
//    JournalEntry(title: "Hello",text: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",rating: 3,date: Date()),
//    JournalEntry(title: "World",text: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",rating: 4,date: Date()),
//    JournalEntry(title: "Hi",text: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",rating: 2,date: Date.now.addingTimeInterval(2*24*60*60)),
//]
