//
//  CurrencyConverterViewModel.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation
import Combine

@MainActor
final class CurrencyConverterViewModel: ObservableObject {
    
    @Published var baseCurrency: String {
        didSet { resetConversionOutput() }
    }
    @Published var targetCurrency: String {
        didSet { resetConversionOutput() }
    }
    @Published var amountString: String
    
    @Published private(set) var convertedAmount: Double?
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    
    private let loadExchangeRates: LoadExchangeRatesUseCase
    private let convertCurrency: ConvertCurrencyUseCase
    private let loadSelectedCurrenciesUseCase: LoadSelectedCurrenciesUseCase
    private let saveSelectedCurrenciesUseCase: SaveSelectedCurrenciesUseCase
    
    init(
        loadExchangeRates: LoadExchangeRatesUseCase,
        convertCurrency: ConvertCurrencyUseCase,
        loadSelectedCurrencies: LoadSelectedCurrenciesUseCase,
        saveSelectedCurrencies: SaveSelectedCurrenciesUseCase,
        defaultAmount: String = "100.00"
    ) {
        self.loadExchangeRates = loadExchangeRates
        self.convertCurrency = convertCurrency
        self.loadSelectedCurrenciesUseCase = loadSelectedCurrencies
        self.saveSelectedCurrenciesUseCase = saveSelectedCurrencies
        
        let selection = self.loadSelectedCurrenciesUseCase.execute()
        self.baseCurrency = selection.baseCurrency ?? "USD"
        self.targetCurrency = selection.targetCurrency ?? "EUR"
        self.amountString = defaultAmount
    }
    
    func convert() {
        resetConversionOutput()
        
        guard let amount = Double(amountString) else {
            errorMessage = CurrencyExchangeError.invalidAmount.localizedDescription
            convertedAmount = nil
            return
        }
        
        Task {
            await performConversion(amount: amount)
        }
    }
    
    private func performConversion(amount: Double) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await loadExchangeRates.execute(baseCurrency: baseCurrency)
            convertedAmount = try convertCurrency.execute(
                amount: amount,
                baseCurrency: baseCurrency,
                targetCurrency: targetCurrency
            )
            saveSelectedCurrenciesUseCase.execute(
                baseCurrency: baseCurrency,
                targetCurrency: targetCurrency
            )
        } catch {
            resetConversionOutput()
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
    }
    
    private func resetConversionOutput() {
        convertedAmount = nil
        errorMessage = nil
    }
}
