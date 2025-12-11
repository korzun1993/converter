//
//  LoadExchangeRatesUseCase.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

protocol LoadExchangeRatesUseCase {
    func execute(baseCurrency: String) async throws
}

struct LoadExchangeRatesUseCaseImpl: LoadExchangeRatesUseCase {
    
    private let service: CurrencyExchangeService
    private let storage: CurrencyDataStore
    
    init(
        service: CurrencyExchangeService,
        storage: CurrencyDataStore
    ) {
        self.service = service
        self.storage = storage
    }
    
    func execute(baseCurrency: String) async throws {
        if storage.hasRates(for: baseCurrency) {
            return
        }
        
        let response = try await service.fetchRates(baseCurrency: baseCurrency)
        storage.saveRates(response.rates, for: baseCurrency)
    }
}
