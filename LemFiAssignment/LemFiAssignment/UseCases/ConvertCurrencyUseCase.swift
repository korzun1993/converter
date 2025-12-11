//
//  ConvertCurrencyUseCase.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

protocol ConvertCurrencyUseCase {
    func execute(amount: Double, baseCurrency: String, targetCurrency: String) throws -> Double
}

struct ConvertCurrencyUseCaseImpl: ConvertCurrencyUseCase {
    
    private let storage: CurrencyDataStore
    
    init(storage: CurrencyDataStore) {
        self.storage = storage
    }
    
    func execute(amount: Double, baseCurrency: String, targetCurrency: String) throws -> Double {
        guard let rate = storage.loadRate(baseCurrency: baseCurrency, targetCurrency: targetCurrency) else {
            throw CurrencyExchangeError.missingRate
        }
        return amount * rate
    }
}
