//
//  State_Task3_View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI

struct State_Task3_View: View {
    
    @State private var isEnabled = false
    var body: some View {
        
        ChildView(isEnabled: $isEnabled)
    }
}

#Preview {
    State_Task3_View()
}


struct ChildView: View{
    
    @Binding var isEnabled: Bool
    
    var body: some View{
        
        Button(isEnabled ? "Disable" : "Enable") {
            isEnabled.toggle()
        }
    }
}


/*
 
 Create a parent view with a `@State` boolean variable and a child view that accepts a `@Binding<Bool>`. Use this to control a toggle from the child that updates the parent state.
 
 

 */
