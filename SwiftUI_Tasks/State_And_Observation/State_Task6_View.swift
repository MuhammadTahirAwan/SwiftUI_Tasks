//
//  State_Task6_View.swift
//  SwiftUI_Tasks
//
//  Created by Tahir Awan on 30/11/2026.
//

import SwiftUI

@Observable
class FormModel {
    var username: String = ""
}

struct State_Task6_View: View {
    
    @State private var formModel = FormModel()
    @State private var submittedMessage: String?
    
    var body: some View {
        
        NavigationStack{
            Form{
                
                Section("Personal Details"){
                    TextField("Username", text: $formModel.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    Text("\(formModel.username)")
                }
                
                Section {
                    Button("Submit") {
                        submittedMessage = "Submitted username: \(formModel.username)"
                    }
                    .disabled(formModel.username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                
                if let submittedMessage {
                    Section {
                        Text(submittedMessage)
                            .foregroundStyle(.green)
                    }
                }
                
                
            }.navigationTitle("Sign Up")
            
        }
        
    }
}

#Preview {
    State_Task6_View()
}


/*
 

 Create a simple form with a text input (e.g., email or username). Create @Observable FormModel which is stored in a view @state private var. Make text field to display/update `username` var stored in FormModel. Add a submit button that is enabled when `username` is not empty
 
 
*/
