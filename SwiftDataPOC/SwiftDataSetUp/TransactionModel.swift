//
//  TransactionModel.swift
//  SwiftDataPOC
//
//  Created by dilshad haidari on 11/10/25.
//

import Foundation
import SwiftData

@Model
class TransactionModel {
    
    var id: UUID
    var amount: Double
    var date: Date
    var desc: String
    var paidBy: String
    var transactionCategory: String
    
    init(id: UUID, amount: Double = 0, date: Date = .now, desc: String = "", paidBy: String = "", transactionCategory: String = "") {
        self.id = id
        self.amount = amount
        self.date = date
        self.desc = desc
        self.paidBy = paidBy
        self.transactionCategory = transactionCategory
    }
    
}
