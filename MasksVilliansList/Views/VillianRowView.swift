//
//  VillianRowView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

struct VillianRowView: View {
    @Environment(\.colorScheme) var colorScheme
    
    let villian: Villian
    
    var body: some View {
        GroupBox {
            
            nameAndGen
            
            if colorScheme == .dark {
                Divider().overlay(villian.generation.textColor)
            } else {
                Divider().overlay(.black)
            }
            
            conditions
            
        }
        // This style sets the background color of the card to match the generation of the villian. Except for 'modern', which is colored platinum.
        .backgroundStyle(villian.generation.bgColor)

    }
}

private extension VillianRowView {
    // Displays the villian's villian name, and the generation to which they belong.
    var nameAndGen: some View {
        
        // Villian Name.
        VStack(alignment: .center, spacing: 12) {
            
            if colorScheme == .dark {
                Text(villian.villianName)
                    .font(.title)
                    .foregroundStyle(villian.generation.textColor)
                    .bold()
                
                // Generation.
                Text("The " + villian.generation.rawValue + " Generation")
                    .foregroundStyle(villian.generation.textColor)
                    .font(.subheadline)

            } else {
                Text(villian.villianName)
                    .font(.title)
                    .bold()
                
                // Generation.
                Text("The " + villian.generation.rawValue + " Generation")
                    .font(.subheadline)

            }
            
        }
    }
    
    // Displays the list of conditions each villian has, and which conditions are marked.
    var conditions: some View {
        Grid(horizontalSpacing: 10, verticalSpacing: 15) {
            // For the condition titles.
            GridRow {
                if villian.usesAngry {
                    if colorScheme == .dark {
                        Text("Angry")
                            .font(.caption)
                            .foregroundStyle(villian.generation.textColor)
                    } else {
                        Text("Angry")
                            .font(.caption)
                    }
                }
                
                if villian.usesAfraid {
                    if colorScheme == .dark {
                        Text("Afraid")
                            .font(.caption)
                            .foregroundStyle(villian.generation.textColor)
                    } else {
                        Text("Afraid")
                            .font(.caption)
                    }
                }
                
                if villian.usesGuilty {
                    if colorScheme == .dark {
                        Text("Guilty")
                            .font(.caption)
                            .foregroundStyle(villian.generation.textColor)
                    } else {
                        Text("Guilty")
                            .font(.caption)
                    }
                }
                
                if villian.usesHopeless {
                    if colorScheme == .dark {
                        Text("Hopeless")
                            .font(.caption)
                            .foregroundStyle(villian.generation.textColor)
                    } else {
                        Text("Hopeless")
                            .font(.caption)
                    }
                }
                
                if villian.usesInsecure {
                    if colorScheme == .dark {
                        Text("Insecure")
                            .font(.caption)
                            .foregroundStyle(villian.generation.textColor)
                    } else {
                        Text("Insecure")
                            .font(.caption)
                    }
                }
                
            }
            
            // For if the conditions are marked.
            GridRow {
                if villian.usesAngry {
                    CheckDisplayView(checked: villian.angry, isDarkMode: colorScheme == .dark, bgColor: villian.generation.textColor)
                }
                
                if villian.usesAfraid {
                    CheckDisplayView(checked: villian.afraid, isDarkMode: colorScheme == .dark, bgColor: villian.generation.textColor)
                        
                }
                
                if villian.usesGuilty {
                    CheckDisplayView(checked: villian.guilty, isDarkMode: colorScheme == .dark, bgColor: villian.generation.textColor)
                        
                }
                
                if villian.usesHopeless {
                    CheckDisplayView(checked: villian.hopeless, isDarkMode: colorScheme == .dark, bgColor: villian.generation.textColor)
                        
                }
                
                if villian.usesInsecure {
                    CheckDisplayView(checked: villian.insecure, isDarkMode: colorScheme == .dark, bgColor: villian.generation.textColor)
                        
                }
            }
        }
         
    }
    
    
}

// Preview card!
#Preview("Viral") {
    VillianRowView(villian: .viral)
        .padding()
}

#Preview("All Examples") {
    VillianRowView(villian: .viral)
    
    Divider().padding(.leading, 80)
    
    VillianRowView(villian: .spider)
    
    Divider().padding(.leading, 80)
}
