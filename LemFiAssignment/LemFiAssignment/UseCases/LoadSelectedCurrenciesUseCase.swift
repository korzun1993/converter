//
//  LoadSelectedCurrenciesUseCase.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

protocol LoadSelectedCurrenciesUseCase {
    func execute() -> SelectedCurrencies
}

struct LoadSelectedCurrenciesUseCaseImpl: LoadSelectedCurrenciesUseCase {
    
    private let storage: CurrencyDataStore
    
    init(storage: CurrencyDataStore) {
        self.storage = storage
    }
    
    func execute() -> SelectedCurrencies {
        storage.loadSelectedCurrencies()
    }
}
