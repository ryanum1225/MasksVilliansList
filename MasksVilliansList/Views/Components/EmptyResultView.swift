//
//  EmptyResultView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// View that displays no results. For use when there is no data, or if a search query resulted in 0 results.
struct EmptyResultView: View {
    var whyEmpty: EmptyResultCases
    
    var body: some View {
        GroupBox {
            VStack {
                title
                
                Divider()
                
                description
            }
        }
    }
}

/// The reasons why we might get a NoResultsView.
enum EmptyResultCases {
    case noSearches
    case noVillians
    case noRecents
}

private extension EmptyResultView {
    // Display a header that explains the type of error.
    @ViewBuilder
    var title: some View {
        switch(whyEmpty) {
            case .noSearches:
                Text("No search results")
                    .font(.title)
            case .noVillians:
                Text("No villians in list")
                .font(.title)
            case .noRecents:
                Text("No recently viewed villians")
                .font(.title)
        }
    }
    
    // Give some more details on the error, and how to maybe fix it.
    @ViewBuilder
    var description: some View {
        switch(whyEmpty) {
            case .noSearches:
                Text("Your search retrieved no villians. Maybe try changing some of the filters in settings?")
            case .noVillians:
                Text("There are no villians stored in the villian list. To get started, tap the \"Create\" button in the upper right corner.")
            case .noRecents:
                Text("You have not viewed any villians. This may be because you have not created any villians yet, or because you have not viewed any villians yet.")
        }
    }
}

#Preview{
    EmptyResultView(whyEmpty: .noSearches)
    
    EmptyResultView(whyEmpty: .noVillians)
    
    EmptyResultView(whyEmpty: .noRecents)
}
