//
//  VillianDetailView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// Detail view that lets a user see more details about their selected villian.
struct VillianDetailView: View {
    @Environment(VillianListViewModel.self)
    private var listViewModel
    
    @Environment(\.colorScheme) var colorScheme
    
    @Binding var villian: Villian
    
    @State private var detailViewModel = VillianDetailViewModel()
    
    @State private var editViewModel: AddEditVillianViewModel?
    
    var body: some View {
        ScrollView {
            nameDisplay
            
            // All dividers are like this, so that we don't have black colored dividers in dark mode.
            if colorScheme == .dark {
                Divider().overlay(villian.generation.textColor)
            } else {
                Divider().overlay(.black)
            }
            
            allProperties
            
            if colorScheme == .dark {
                Divider().overlay(villian.generation.textColor)
            } else {
                Divider().overlay(.black)
            }
            
            conditions
            
            if colorScheme == .dark {
                Divider().overlay(villian.generation.textColor)
            } else {
                Divider().overlay(.black)
            }
            
            moveListSec
            
            if colorScheme == .dark {
                Divider().overlay(villian.generation.textColor)
            } else {
                Divider().overlay(.black)
            }
            
            backgroundSec
            
        }
        
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") {
                    villian.lastUpdated = Date()
                    
                    editViewModel = AddEditVillianViewModel(villian: villian)
                    detailViewModel.isEditing = true
                }
            }
        }
        // Hide the tab-bar at the bottom.
        .toolbar(.hidden, for: .tabBar)
        
        .navigationDestination(isPresented: $detailViewModel.isEditing) {
            if let editViewModel {
                EditVillianView(viewModel: editViewModel)
            }
        }
        .onChange(of: detailViewModel.isEditing) { _, isNowEditing in
            if !isNowEditing, let vm = editViewModel {
                villian = vm.villian
            }
        }
        .onAppear {
            // When the view first appears, add this villian to the recent dictionary.
            listViewModel.addToRecent(villian)
        }
    }
}

private extension VillianDetailView {
    // Display the Villian Name at the top.
    var nameDisplay: some View {
        GroupBox {
            VStack(alignment: .center) {
                if colorScheme == .dark {
                    Text(villian.villianName)
                        .font(.largeTitle.bold())
                        .frame(width: .infinity, alignment: .center)
                        .padding(.top)
                        .padding(.leading)
                        .padding(.bottom)
                        .foregroundStyle(villian.generation.textColor)
                    
                    Text("The \(villian.generation.rawValue) Generation")
                        .font(.title2)
                        .frame(width: .infinity, alignment: .center)
                        .foregroundStyle(villian.generation.textColor)

                } else {
                    Text(villian.villianName)
                        .font(.largeTitle.bold())
                        .frame(width: .infinity, alignment: .center)
                        .padding(.top)
                        .padding(.leading)
                        .padding(.bottom)
                    
                    Text("The \(villian.generation.rawValue) Generation")
                        .font(.title2)
                        .frame(width: .infinity, alignment: .center)

                }
            }
            
            Spacer()
            
        }.backgroundStyle(villian.generation.bgColor)
        
            
    }
    
    // Display the Real Name and the Drive of the Villian.
    var allProperties: some View {
        // All other properties.
        Grid(horizontalSpacing: 10, verticalSpacing: 15) {
            
            GridRow(alignment: .center) {
                Text("Real Name: ")
                    .font(.title2)
                    .frame(alignment: .trailingLastTextBaseline)
                
                Text(villian.realName)
                    .font(.title2)
                    .frame(alignment: .leadingFirstTextBaseline)
            }
            
            GridRow(alignment: .center) {
                Text("Drive: ")
                    .font(.title2)
                    .gridColumnAlignment(.trailing)
                
                Text(villian.drive)
                    .frame(alignment: .topLeading)
            }
        }
    }
    
    // Display the list of condtions, along with checkboxes that allows the user to set and remove conditions at any time.
    var conditions: some View {
        VStack {
            Text("Conditions")
                .font(.title2)
                .bold()
            
            Grid(horizontalSpacing: 10, verticalSpacing: 15) {
                
                // For the condition titles.
                GridRow(alignment: .center) {
                    if villian.usesAngry {
                        Text("Angry").font(.title2)
                    }
                    
                    if villian.usesAfraid {
                        Text("Afraid").font(.title2)
                    }
                    
                    if villian.usesGuilty {
                        Text("Guilty").font(.title2)
                    }
                    
                    if villian.usesHopeless {
                        Text("Hopeless").font(.title2)
                    }
                    
                    if villian.usesInsecure {
                        Text("Insecure").font(.title2)
                    }
                }
                
                // For the checkboxes.
                GridRow(alignment: .center) {
                    if villian.usesAngry {
                        CheckBoxView(checked: $villian.angry)
                    }
                    
                    if villian.usesAfraid {
                        CheckBoxView(checked: $villian.afraid)
                    }
                    
                    if villian.usesGuilty {
                        CheckBoxView(checked: $villian.guilty)
                    }
                    
                    if villian.usesHopeless {
                        CheckBoxView(checked: $villian.hopeless)
                    }
                    
                    if villian.usesInsecure {
                        CheckBoxView(checked: $villian.insecure)
                    }
                }
                
            }.padding(.top, -1).padding(.leading).padding(.bottom)
        }
    }
    
    // Display the background of the villian.
    var backgroundSec: some View {
        VStack {
            Text("Background")
                .font(.title2)
                .bold()
                .frame(alignment: .center)
                .padding(.top)
            
            Text(villian.background)
                .padding(.leading)
        }
    }
    
    // Display all the moves of the villian, as a list. I couldn't get the List view to work.
    var moveListSec: some View {
        VStack {
            Text("Moves")
                .font(.title2)
                .bold()
            
            let movesList = villian.moves.components(separatedBy: "|")
            
            ForEach(movesList, id: \.self) { move in
                    Text("- " + move)
                    .frame(maxWidth: 300, alignment: .leading)
            }
        }
    }
}

#Preview {
    @Previewable @State var vil = Villian.iconoclast
    NavigationStack {
        VillianDetailView(villian: $vil)
    }
}
