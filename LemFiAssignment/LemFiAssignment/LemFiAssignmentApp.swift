//
//  LemFiAssignmentApp.swift
//  LemFiAssignment
//
//  Created by Kirils Sivokozs on 17/11/2025.
//

import SwiftUI

@main
struct LemFiAssignmentApp: App {
    
    private let container = DependencyContainer.shared
    
    var body: some Scene {
        WindowGroup {
            CurrencyConverterView(
                viewModel: CurrencyConverterViewModel(
                    loadExchangeRates: container.loadExchangeRatesUseCase,
                    convertCurrency: container.convertCurrencyUseCase,
                    loadSelectedCurrencies: container.loadSelectedCurrenciesUseCase,
                    saveSelectedCurrencies: container.saveSelectedCurrenciesUseCase
                )
            )
        }
    }
}
