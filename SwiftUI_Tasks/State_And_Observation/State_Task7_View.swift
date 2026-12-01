//
//  State_Task7_View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI
import Observation


@Observable
class CounterModel {
    var counter: Int = 0
}

struct State_Task7_View: View {
    
    @State private var counterObj = CounterModel()
    var body: some View {
        
        
        VStack(spacing: 24) {
            View1(counter: counterObj)
            
            Divider()
            
            View2(counter: counterObj)
        }
        .padding()
    }
}



struct View1: View {
    
    let counter: CounterModel
    
    var body: some View {
        VStack(spacing: 12) {
            Text("View 1")
                .font(.headline)
            
            Text("Count: \(counter.counter)")
                .font(.largeTitle.bold())
            
            Button("Increment from View 1") {
                counter.counter += 1
            }
            .buttonStyle(.borderedProminent)
        }
    }
}


struct View2: View {
    
    let counter: CounterModel
    var body: some View {
        VStack(spacing: 12) {
            Text("View 2")
                .font(.headline)
            
            Text("Count: \(counter.counter)")
                .font(.largeTitle.bold())
            
            Button("Increment from View 2") {
                counter.counter += 1
            }
            .buttonStyle(.bordered)
        }
    }
}


#Preview {
    State_Task7_View()
}



/*
 
 Create a `@Observable` object that holds a shared counter. Display the counter in two separate views. When incremented from one view, the change should reflect immediately in the other view.
 
 */
