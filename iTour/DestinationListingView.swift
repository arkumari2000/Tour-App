//
//  DestinationListingView.swift
//  iTour
//
//  Created by Archana Kumari on 03/10/25.
//

import SwiftUI
import SwiftData

struct DestinationListingView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: [SortDescriptor(\Destination.priority, order: .reverse), SortDescriptor(\Destination.name)]) var destiantions: [Destination]
    
    var body: some View {
        List {
            ForEach(destiantions) { destination in
                NavigationLink(value: destination) {
                    VStack(alignment: .leading) {
                        Text(destination.name)
                            .font(.headline)
                        
                        Text(destination.date.formatted(date: .long, time: .shortened))
                    }
                }
            }
            .onDelete(perform: deleteDesinations)
        }
    }
    
    init(sort: SortDescriptor<Destination>, searchString: String) {
        _destiantions = Query(filter: #Predicate {
            if searchString.isEmpty {
                return true
            } else {
                return $0.name.localizedStandardContains(searchString)
            }
        }, sort: [sort])
    }
    
    func deleteDesinations(_ indexSet: IndexSet) {
        for index in indexSet {
            let destination = destiantions[index]
            modelContext.delete(destination)
        }
    }
}

#Preview {
    DestinationListingView(sort: SortDescriptor(\Destination.name), searchString: "")

}
