//
//  DatabaseRepository.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 16/10/25.
//

import Foundation

protocol DatabaseRepository{
    associatedtype Model
    
    func fetchAll() throws -> [Model]
//    func fetchById(id: Int) throws -> Model?
    func addTransaction(model: Model) throws
    func delete(model: Model) throws
    func search(keyword: String) throws -> [Model]
    
}
