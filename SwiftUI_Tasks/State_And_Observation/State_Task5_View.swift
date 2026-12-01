//
//  State_Task5_View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI

struct State_Task5_View: View {
    
    @State private var items = [Item(name: "Wifi"),
                                Item(name: "Bluetooth"),
                                Item(name: "Airdrop"),
                                Item(name: "Sound")]
    var body: some View {
        
        
        List($items){ $item in
            
            Toggle(item.name, isOn: $item.isEnabled)
        }
    }
}

#Preview {
    State_Task5_View()
}



/*
 
 Create a list of settings using an array of custom structs. Each item has a name and a `Bool` flag. Use `@State` to track the array and display toggles for each item that update their state.
 
 */
