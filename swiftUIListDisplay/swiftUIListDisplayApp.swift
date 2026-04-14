//
//  swiftUIListDisplayApp.swift
//  swiftUIListDisplay
//
//  Created by Parth Mehta on 08/04/26.
//

import SwiftUI
import SwiftData

@main
struct swiftUIListDisplayApp: App {
    
    var sharedModelContainer: ModelContainer = {
        
        let schema = Schema([
            JournalEntry.self
        ])
        
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do{
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        }catch{
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            DayGeneralView()
        }.modelContainer(sharedModelContainer)
    }
}
