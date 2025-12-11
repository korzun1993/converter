//
//  SaveSelectedCurrenciesUseCase.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

protocol SaveSelectedCurrenciesUseCase {
    func execute(baseCurrency: String, targetCurrency: String)
}

struct SaveSelectedCurrenciesUseCaseImpl: SaveSelectedCurrenciesUseCase {
    
    private let storage: CurrencyDataStore
    
    init(storage: CurrencyDataStore) {
        self.storage = storage
    }
    
    func execute(baseCurrency: String, targetCurrency: String) {
        storage.save(baseCurrency: baseCurrency, targetCurrency: targetCurrency)
    }
}
