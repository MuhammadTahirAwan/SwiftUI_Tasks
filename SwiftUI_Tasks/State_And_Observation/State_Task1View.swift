//
//  State_Task1View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI

struct State_Task1View: View {
    
    @State private var counter = 0
    var body: some View {
        
        
        VStack{
            
            Text("\(counter)")
            
            Button("Tap me +1"){
                
                counter += 1
            }
        }
        
        
    }
}

#Preview {
    State_Task1View()
}


/*
 
 Create a SwiftUI view with a counter displayed using `Text` and a `Button` labeled “+1”. Tapping the button should increment the counter using a `@State` property.
 */
