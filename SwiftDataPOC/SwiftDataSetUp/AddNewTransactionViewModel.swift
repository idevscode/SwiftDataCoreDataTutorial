//
//  AddNewTransactionViewModel.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 11/10/25.
//

import Foundation
import Combine
import SwiftData
import SwiftUI
import _SwiftData_SwiftUI

@MainActor
class AddNewTransactionViewModel: ObservableObject {
    var transactions: [TransactionModel] = []
    private var dataseRepository: AnyDatabaseRepository<TransactionModel>

    
    init(databaseRepository: AnyDatabaseRepository<TransactionModel>){
        self.dataseRepository = databaseRepository
        validateInputs()
        
    }
    
    @Published var name: String = ""
    @Published var amount: String = ""
    @Published var isValid: Bool = false
    
    func validateInputs(){
        
        Publishers.CombineLatest($name, $amount)
            .receive(on: DispatchQueue.main)
            .map { self.validate(name: $0, amount: $1) }
            .assign(to: &$isValid)

    }
    
    func addTransaction(){
        let transaction1 = TransactionModel(id: UUID(), amount: Double(amount) ?? 0, desc: "\(name) added amount of \(amount) rupees", paidBy: name)
        do{
            try  dataseRepository.addTransaction(model: transaction1)
        }catch{
            print("error adding \(error)")
        }
    }
    

    
    private func validate(name: String, amount: String) -> Bool{
        guard  !name.trimmingCharacters(in: .whitespaces).isEmpty else {return false}
        guard  Double(amount) ?? 0 > 0 else {return false}
        
        return true
    }
    
    
}

struct AnyDatabaseRepository<T>: DatabaseRepository {
    private let _fetchAll: () throws -> [T]
    private let _add: (T) throws -> Void
    private let _delete: (T) throws -> Void
    private let _search: (String) throws -> [T]
    
    init<R: DatabaseRepository>(_ repository: R) where R.Model == T {
        _fetchAll = repository.fetchAll
        _add = repository.addTransaction
        _delete = repository.delete
        _search = repository.search
    }
    
    
    func fetchAll() throws -> [T] {
        try _fetchAll()
    }
    
    
    func addTransaction(model: T) throws {
        try _add(model)
    }
    
    
    func delete(model: T) throws {
        try _delete(model)
    }
    
    
    func search(keyword: String) throws -> [T] { try _search(keyword)
    }
}

