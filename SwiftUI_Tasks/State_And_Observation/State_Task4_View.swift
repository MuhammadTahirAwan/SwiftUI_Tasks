//
//  State_Task4_View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI

struct State_Task4_View: View {
    
    @State private var user = User(
        name: "Tahir",
        age: 27,
        location: "Buenos Aires",
        isPremium: true,
        email: "tahir@example.com"
    )

    var body: some View {
        
        
        Form{
            
            Section("Live Profile Preview"){
                
                Text("Name: \(user.name)")
                    .font(.headline)
                
                Text("Email: \(user.email)")
                    .foregroundStyle(.secondary)
                
                Text("Location: \(user.location)")
                    .foregroundStyle(.secondary)
            }
            
            
            Section("Edit Profile") {
                TextField("Name", text: $user.name)
                
                TextField("Email", text: $user.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                
                TextField("Location", text: $user.location)
            }
        }
    }
}

#Preview {
    State_Task4_View()
}


/*
 
 Define a user profile model using the `@Observable` macro with properties like `name` and `email`. Create a view where you can edit these fields using `TextField`, and the UI updates in real time.
 
 */
