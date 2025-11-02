//
//  AddNewTransaction.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 11/10/25.
//
import SwiftUI
import SwiftData

struct AddNewTransaction: View {
    @StateObject private var viewModel: AddNewTransactionViewModel
    @Environment(\.dismiss) private var dismiss
    

    init(modelContext: ModelContext) {
        print("modelContext \(modelContext) #AddNewTransaction")
            let repository = AnyDatabaseRepository(SwiftDataTransactionRepository(context: modelContext))
            _viewModel = StateObject(wrappedValue: AddNewTransactionViewModel(databaseRepository: repository))
    }
    
    var body: some View {
        
        VStack {
            TextField("Name", text: $viewModel.name)
                .padding()
            
            TextField("Amount", text: $viewModel.amount)
                .padding()
            
            Spacer()
        }
        .padding()
        .navigationTitle("New Transaction")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Save") {
                            print("Save tapped ✅")
                            viewModel.addTransaction()
                            dismiss()
                        }
                        .disabled(!viewModel.isValid)
                    }
                }
                .onAppear{
                    viewModel.validateInputs()
                }
    }
    
}
