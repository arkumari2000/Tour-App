//
//  iTourApp.swift
//  iTour
//
//  Created by Archana Kumari on 03/10/25.
//

import SwiftUI
import SwiftData

@main
struct iTourApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Destination.self)
    }
}
