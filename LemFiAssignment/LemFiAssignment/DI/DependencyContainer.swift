//
//  DependencyContainer.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

final class DependencyContainer {
    
    static let shared = DependencyContainer()
    
    let currencySelectionStorage: CurrencyDataStore
    let currencyExchangeService: CurrencyExchangeService
    
    let loadExchangeRatesUseCase: LoadExchangeRatesUseCase
    let convertCurrencyUseCase: ConvertCurrencyUseCase
    let loadSelectedCurrenciesUseCase: LoadSelectedCurrenciesUseCase
    let saveSelectedCurrenciesUseCase: SaveSelectedCurrenciesUseCase
    
    private init() {
        let storage = UserDefaultsCurrencyDataStore()
        let service = CurrencyExchangeServiceImpl()
        
        self.currencySelectionStorage = storage
        self.currencyExchangeService = service
        
        self.loadExchangeRatesUseCase = LoadExchangeRatesUseCaseImpl(
            service: service,
            storage: storage
        )
        self.convertCurrencyUseCase = ConvertCurrencyUseCaseImpl(
            storage: storage
        )
        self.loadSelectedCurrenciesUseCase = LoadSelectedCurrenciesUseCaseImpl(
            storage: storage
        )
        self.saveSelectedCurrenciesUseCase = SaveSelectedCurrenciesUseCaseImpl(
            storage: storage
        )
    }
}
