//
//  TransactionListScreen.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 11/10/25.
//

import SwiftUI
import SwiftData

struct TransactionListScreen: View {
    private var modelContext: ModelContext
    @StateObject private var viewModel: TransactionListViewModel
    @State private var showNewTransaction = false
    @State private var searchText = ""
        
        init(modelContext: ModelContext) {
            self.modelContext = modelContext
            let repository = AnyDatabaseRepository(SwiftDataTransactionRepository(context: modelContext))
            _viewModel = StateObject(wrappedValue: TransactionListViewModel(repository: repository))
            print("init TransactionListScreen \(modelContext)")
        }
    
    
    
    private var filteredTxnModel: [TransactionModel] {
        guard !searchText.isEmpty else {return viewModel.transactions}
        return viewModel.transactions.filter { model in
            model.paidBy.localizedCaseInsensitiveContains(self.searchText)
        }
    }
        
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredTxnModel, id:\.id){ transaction in
                    VStack{
                        HStack{
                            Text(transaction.paidBy)
                                .font(.system(size: 20, weight: .semibold))
                                .lineLimit(1)
                            Spacer()
                            Text("₹ \(transaction.amount, specifier: "%.2f")")
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                        .padding(.vertical, 5)
                        HStack(alignment: .top){
                            Text(transaction.desc)
                                .lineLimit(2)
                                .truncationMode(.tail)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            Spacer()
                            Text(transaction.date.formatted(date: .abbreviated, time: .omitted))
                                .font(.caption)
                            
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding()
                }
                .onDelete(perform: deleteTransaction)
            }
            .searchable(text: $searchText, prompt: "Search by name")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showNewTransaction = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationDestination(isPresented: $showNewTransaction) {
                print("modelContext \(modelContext) #navigationDestination")
                return AddNewTransaction(modelContext: modelContext)
            }
            .onChange(of: showNewTransaction) { oldValue, newValue in
                if(!newValue) {
                    viewModel.fetchTransactions()
                }
            }
        }

    }
    
    func deleteTransaction(at offset: IndexSet){
        viewModel.deleteTransaction(at: offset)
    }
    

}

#Preview {
    let container = try! ModelContainer(for: TransactionModel.self, configurations: .init(isStoredInMemoryOnly: true))
    
    let context = container.mainContext
    let transaction1 = TransactionModel(id: UUID(), amount: 100, desc: "Dinner at BBQ Nation - Group outing with college friends", paidBy: "Sunil Kumar")
    context.insert(transaction1)
    
    
    return TransactionListScreen(modelContext: context)
        .modelContainer(container)
}
