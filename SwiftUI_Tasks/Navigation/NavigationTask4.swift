//
//  NavigationTask4.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 27/11/2026.
//

import SwiftUI

struct NavigationTask4: View {
    var body: some View {
        NavigationStack{
            VStack{
            
                Text("Welcome to My App")
                
            }.padding()
                .navigationTitle("My APP")
                .toolbarBackground(.indigo, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        NavigationLink {
                            SettingsView2()
                        } label: {
                            Image(systemName: "gearshape.fill")
                        }
                    }
                }
        }
    }
}

struct SettingsView2: View {
    var body: some View {
        Text("Settings Screen")
            .font(.largeTitle)
            .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    NavigationTask4()
}


/*
 
 Create an app with a `NavigationStack` and customize the appearance of the navigation bar:
 Add a title for the navigation bar in the first view (e.g., “My App”).
 Customize the navigation bar color using the `.toolbarBackground` modifier.
 Include a button in the navigation bar that navigates to a "Settings" screen.
 Hide the navigation bar on "Settings screen".
 
 */
