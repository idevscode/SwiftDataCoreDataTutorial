//
//  TransactionListViewModel.swift
//  SwiftDataPOC
//
//  Created by Dilshad Haidari on 01/11/25.
//

import SwiftUI

class TransactionListViewModel: ObservableObject {
    
    var repository: AnyDatabaseRepository<TransactionModel>
    @Published var transactions: [TransactionModel] = []
    
    
    init (repository: AnyDatabaseRepository<TransactionModel>) {
        self.repository = repository
        Task{
            await fetchTransactions()
        }
        
    }
    
    @MainActor
    func deleteTransaction(at offsets: IndexSet) {
        for index in offsets{
            let txn = transactions[index]
            try? repository.delete(model: txn)
        }
        transactions.remove(atOffsets: offsets)
    }
    
    
    @MainActor
    func fetchTransactions(){
        do {
            self.transactions = try repository.fetchAll()
        } catch{
            print("error fetching transactions")
        }
    }
    
    
}
