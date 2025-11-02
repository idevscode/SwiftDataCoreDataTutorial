//
//  SwiftDataTransactionRepository.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 16/10/25.
//

import SwiftData

class SwiftDataRepository<T: PersistentModel>: DatabaseRepository{
    var context: ModelContext
    init(context: ModelContext){
        self.context = context
    }
    
    func fetchAll() throws -> [T] {
        try context.fetch(FetchDescriptor<T>())
    }
    
    func addTransaction(model: T) throws {
        context.insert(model)
        try context.save()
    }
    
    func delete(model: T) throws {
        context.delete(model)
        try context.save()
    }
    
    func search(keyword: String) throws -> [T] {
        try fetchAll()
    }
    
    
}

class SwiftDataTransactionRepository : SwiftDataRepository<TransactionModel>{
    
    override func search(keyword: String) throws -> [TransactionModel] {
        let all = try super.fetchAll()
        let filteredModel = all.filter { model in
            model.paidBy.contains(keyword)
        }
        return filteredModel
    }
}

