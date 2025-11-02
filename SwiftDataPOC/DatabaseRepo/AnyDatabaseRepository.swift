//
//  AnyDatabaseRepository.swift
//  SwiftDataPOC
//
//  Created by Dilshad Haidari on 01/11/25.
//

//struct AnyDatabaseRepository<T>: DatabaseRepository {
//    
//    private let _fetchAll: () throws -> [T]
//    private let _add: (T) throws -> Void
//    private let _delete: ()  throws -> Void
//    private let _search: (String) throws -> [T]
//    
//    
//    
//    
//    
//    
//    
//    init<R: DatabaseRepository>(_ repository: R) where R.Model == T {
//        _fetchAll = repository.fetchAll
//        _add = repository.add
//        _delete = repository.delete
//        _search = repository.search
//        
//    }
//    
//    
//    
//}
