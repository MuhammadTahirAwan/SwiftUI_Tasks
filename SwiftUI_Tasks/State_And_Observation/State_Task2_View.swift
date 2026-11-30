//
//  State_Task2_View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI

struct State_Task2_View: View {
    
    @State private var showText = false
    
    var body: some View {
        
        
        VStack{
            
            if showText{
                Text("Hello, SwiftUI!")
            }
            
            
            Toggle(isOn: $showText) {
                Text(showText ? "Hide Text" : "Show Text")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
        }.padding()
    }
}

#Preview {
    State_Task2_View()
}


/*
 
 @State private var isDarkMode = false
 
 var body: some View {
 
 ZStack {
 (isDarkMode ? Color.black : Color.white)
 .ignoresSafeArea()
 
 Toggle(isOn: $isDarkMode) {
 Text(isDarkMode ? "Dark Mode" : "Light Mode")
 .font(.headline)
 .foregroundStyle(isDarkMode ? .white : .black)
 }
 .toggleStyle(
 CustomToggleStyle(
 systemImage: isDarkMode ? "moon.fill" : "sun.max.fill",
 activeColor: .indigo
 )
 )
 */


/*
 
 Use `@State` and `Toggle` to conditionally show or hide a `Text("Hello, SwiftUI!")` label. The label should appear only when the toggle is ON.
 
 

 */
